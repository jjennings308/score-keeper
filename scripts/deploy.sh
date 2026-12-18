#!/usr/bin/env bash
#
# Deploy the latest origin/main of ScoreKeeper on the server.
#
# Run as your normal (sudo-capable) login user:
#     /var/www/score/scripts/deploy.sh            # deploy if origin/main has new commits
#     /var/www/score/scripts/deploy.sh --force    # re-run every step even if up to date
#
# Commands that touch the checkout run as whoever owns it.
#
# Overrides (the defaults suit this server):
#     SCORE_APP_DIR     Install to deploy (default /var/www/score)
#     SCORE_SERVICE     systemd unit (default: scorekeeper or scorekepper, whichever exists)
#     SCORE_BRANCH      Branch to deploy (default main)
#     SCORE_SETTINGS    Django settings (default config.settings.production)

set -Eeuo pipefail

APP_DIR="${SCORE_APP_DIR:-/var/www/score}"
BRANCH="${SCORE_BRANCH:-main}"
SETTINGS="${SCORE_SETTINGS:-config.settings.production}"
SERVICE="${SCORE_SERVICE:-}"
PYTHON="$APP_DIR/.venv/bin/python"
BACKUPS_KEPT=10
LOCK_FILE=/tmp/score-deploy.lock

APP_USER=""
PREV_COMMIT=""
DB_BACKUP=""

step() { printf '\n\033[1m==> %s\033[0m\n' "$*"; }
die()  { printf '\n\033[31m✗ %s\033[0m\n' "$*" >&2; exit 1; }
warn() { printf '\033[33m! %s\033[0m\n' "$*" >&2; }

as_app() {
    if [[ $(id -un) == "$APP_USER" ]]; then "$@"; else sudo -u "$APP_USER" "$@"; fi
}
manage() { as_app env DJANGO_SETTINGS_MODULE="$SETTINGS" "$PYTHON" manage.py "$@"; }

# env_value NAME: NAME's value in the app's .env, surrounding quotes dropped.
env_value() {
    as_app grep -m1 "^$1=" "$APP_DIR/.env" 2>/dev/null | cut -d= -f2- \
        | sed -E 's/^["'"'"'](.*)["'"'"']$/\1/' || true
}

find_service() {
    local name
    for name in scorekeeper.service scorekepper.service; do
        if systemctl cat "$name" >/dev/null 2>&1; then echo "$name"; return; fi
    done
}

preflight() {
    [[ -d $APP_DIR/.git ]] || die "$APP_DIR is not a git checkout."
    APP_USER=$(stat -c %U "$APP_DIR")
    cd "$APP_DIR"

    [[ -n $SERVICE ]] || SERVICE=$(find_service)
    [[ -n $SERVICE ]] || die "No scorekeeper service found. Set SCORE_SERVICE to its unit name."

    as_app test -f .env || die "Missing $APP_DIR/.env"
    as_app test -x "$PYTHON" || die "Missing virtual environment at $APP_DIR/.venv"
    command -v npm >/dev/null || die "npm is not installed (needed to build the CSS)."

    # production.py defaults to the soho database, so these must be set explicitly.
    local key
    for key in SECRET_KEY ALLOWED_HOSTS DB_NAME DB_USER DB_PASSWORD; do
        [[ -n $(env_value "$key") ]] || die "$key is not set in $APP_DIR/.env"
    done
}

update_code() {
    local force=$1 branch dirty new_commit

    step "Checking server checkout ($APP_DIR, owner $APP_USER)"
    branch=$(as_app git rev-parse --abbrev-ref HEAD)
    [[ $branch == "$BRANCH" ]] || die "Server is on branch '$branch', expected '$BRANCH'."
    dirty=$(as_app git status --porcelain --untracked-files=no -- . ':!staticfiles')
    [[ -z $dirty ]] || die "Server has uncommitted changes:
$dirty"

    step "Fetching origin/$BRANCH"
    as_app git fetch --quiet origin "$BRANCH"
    PREV_COMMIT=$(as_app git rev-parse HEAD)
    new_commit=$(as_app git rev-parse "origin/$BRANCH")

    if [[ $PREV_COMMIT == "$new_commit" ]]; then
        if ! $force; then
            echo "Already up to date at ${PREV_COMMIT:0:7}. Use --force to re-run all steps."
            exit 0
        fi
    else
        as_app git merge-base --is-ancestor HEAD "origin/$BRANCH" \
            || die "origin/$BRANCH is not a fast-forward of the server checkout."
        as_app git --no-pager log --oneline --no-decorate "HEAD..origin/$BRANCH"
        as_app git merge --ff-only --quiet "origin/$BRANCH"
    fi
}

# build_css FORCE: reinstall node_modules only when package-lock.json changed (or on --force), then build the CSS.
build_css() {
    local force=$1 stamp=node_modules/.lock-sha256 want cache
    want=$(sha256sum package-lock.json | cut -d' ' -f1)
    if ! $force && [[ $(as_app cat "$stamp" 2>/dev/null || true) == "$want" ]]; then
        echo "package-lock.json unchanged, skipping npm ci."
    else
        # A throwaway npm cache: the owner may be www-data, which has no writable home.
        cache=$(as_app mktemp -d)
        as_app env npm_config_cache="$cache" npm ci --no-audit --no-fund
        as_app rm -rf "$cache"
        echo "$want" | as_app tee "$stamp" >/dev/null
    fi
    as_app npx --no-install tailwindcss -i ./static/css/tailwind.css -o ./static/css/output.css --minify
}

backup_db() {
    local dir="$APP_DIR/backups" host port
    DB_BACKUP="$dir/$(date '+%Y%m%d-%H%M%S')-${PREV_COMMIT:0:7}.dump"
    host=$(env_value DB_HOST)
    port=$(env_value DB_PORT)
    as_app mkdir -p -m 700 "$dir"
    # The password goes through the environment, never the command line.
    PGPASSWORD=$(env_value DB_PASSWORD) \
        sudo --preserve-env=PGPASSWORD -u "$APP_USER" pg_dump -Fc -f "$DB_BACKUP" \
        -h "${host:-localhost}" -p "${port:-5432}" -U "$(env_value DB_USER)" "$(env_value DB_NAME)"
    echo "Saved $DB_BACKUP"
    as_app find "$dir" -maxdepth 1 -name '*.dump' -printf '%f\n' | sort -r \
        | tail -n +$((BACKUPS_KEPT + 1)) | while read -r old; do as_app rm -f "$dir/$old"; done
}

# Ask this server's nginx for the site by name. Warns only, as it depends on the nginx setup.
health_check() {
    local host code=""
    host=$(env_value ALLOWED_HOSTS | tr ',' '\n' | tr -d ' ' \
        | grep -vE '^(localhost|127\.|\*|\.|$)' | head -1 || true)
    if [[ -z $host ]]; then
        warn "No public host in ALLOWED_HOSTS; skipping the HTTP check."
        return
    fi
    code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 10 \
        --resolve "$host:443:127.0.0.1" "https://$host/accounts/login/" || true)
    if [[ $code == 200 ]]; then
        echo "https://$host/accounts/login/ returned 200"
    else
        warn "https://$host/accounts/login/ returned ${code:-nothing}. Check: sudo journalctl -u $SERVICE -n 50"
    fi
}

on_failure() {
    [[ -n $PREV_COMMIT ]] || return 0
    cat >&2 <<EOF

Deploy FAILED. The previous commit was ${PREV_COMMIT:0:7}. To roll back the code:
    cd $APP_DIR
    sudo -u $APP_USER git reset --hard $PREV_COMMIT
    then re-run the CSS build and collectstatic, and: sudo systemctl restart $SERVICE
EOF
    if [[ -n $DB_BACKUP ]]; then
        echo "Database backup taken before migrating: $DB_BACKUP" >&2
    fi
}

# Everything runs from main() so bash reads the whole script before git pull can rewrite it.
main() {
    local force=false
    case "${1:-}" in
        --force) force=true ;;
        "") ;;
        *) die "Usage: deploy.sh [--force]" ;;
    esac

    exec 9>"$LOCK_FILE"
    flock -n 9 || die "Another deploy is already running."

    preflight
    trap on_failure ERR
    update_code "$force"

    step "Installing Python requirements"
    as_app "$PYTHON" -m pip install --quiet --no-cache-dir -r requirements.txt
    # Fail before touching the database if either is missing.
    as_app "$PYTHON" -c 'import gunicorn' || die "gunicorn is not installed in .venv"
    as_app "$PYTHON" -c 'import psycopg' 2>/dev/null \
        || as_app "$PYTHON" -c 'import psycopg2' || die "No PostgreSQL driver in .venv"

    step "Building CSS"
    build_css "$force"

    as_app mkdir -p logs

    step "Running Django deploy checks"
    manage check --deploy --fail-level ERROR

    step "Applying migrations"
    if manage migrate --check >/dev/null 2>&1; then
        echo "No migrations to apply."
    else
        step "Backing up the database"
        backup_db
        manage migrate --noinput
    fi

    step "Collecting static files"
    manage collectstatic --noinput

    step "Restarting $SERVICE"
    sudo systemctl restart "$SERVICE"
    sleep 3
    if ! systemctl is-active --quiet "$SERVICE"; then
        sudo systemctl status "$SERVICE" --no-pager -n 20 || true
        false
    fi

    step "Health check"
    health_check

    printf '\n\033[32m✓ Deployed %s\033[0m\n' "$(as_app git --no-pager log -1 --format='%h %s')"
}

main "$@"
