# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Today: family and friends playing card and board games in person (recorded games include Nertz, Flip 7 and Play Nine). One person acts as scorekeeper, usually on a phone at the table, mid-game. A guest scorekeeper can enter scores through a time-limited link without an account.

Later: other groups (other households, clubs) with their own accounts, rosters and history. Confirmed as a direction, not yet built.

Job: record each round in seconds without interrupting the game, see live totals, and know who won.

## Product Purpose

ScoreKeeper keeps score for tabletop games and stores the results. Players join sessions, scores are entered round by round with live totals, and a winner is decided by the game's configured rules. Results accumulate into per-player and per-game stats.

Success is fast live scoring at the table. History and stats matter, but they come second to how quickly and reliably a round can be entered during play.

## Positioning

Game rules live in a reusable game definition (cumulative, target or lowest-score-wins scoring; team or individual play; round limits; winning score; negatives; dealer rotation), so one session setup works across very different games. Rosters (player groups) carry over between sessions, and stats can be filtered by group.

## Operating Context

- Used in person, during play, usually one-handed on a phone; entering a round has to be quicker than the game moves.
- Scores save live over HTMX without page reloads. Rounds can be completed and locked, then edited deliberately.
- Players may be registered users or unregistered people. Unregistered players can be invited by email and claim their profile later (72-hour claim token).
- Runs self-hosted: Django with Gunicorn behind nginx on a server shared with other sites, PostgreSQL in production and SQLite in development. Deploys go through `scripts/deploy.sh`.

## Capabilities and Constraints

- Apps: `games` (rule definitions), `players` (people, groups, teams), `scoring` (sessions, rounds, scores), `stats` (computed from scoring data, no models of its own).
- A session participant is either a player or a team, never both. One score per participant per round.
- Stack is fixed: Django 6, HTMX, Tailwind CSS, server-rendered templates returning HTML fragments for HTMX requests.
- Open: how other groups would be onboarded (signup, invites, or admin-created) is undecided.

## Brand Commitments

The product name is ScoreKeeper. Existing footer line: "Keep track of what matters."

## Evidence on Hand

Real session history from family play exists in the development database (`db.sqlite3`, gitignored). There are no testimonials, usage figures or external references; do not invent any.

## Product Principles

1. Speed at the table comes first: every change is judged by how it affects entering a round mid-game.
2. Rules belong to the game definition, not to special cases in the interface.
3. The scorekeeper should never need an account, and a guest link must be enough to score a game.
4. Results should stay trustworthy: locked rounds, deliberate edits, and a clear winner.
5. Design for a growing set of groups, not only the original family circle.

## Accessibility & Inclusion

No specific needs or required standard were stated. Apply ordinary web accessibility practice (readable contrast, keyboard access, adequate touch targets); this is a default, not a confirmed requirement.
