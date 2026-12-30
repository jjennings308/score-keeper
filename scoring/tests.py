from django.test import TestCase

from games.models import Game
from players.models import Player
from scoring.models import Round, Score, Session, SessionPlayer


def make_session(game, *totals, complete=False):
    """A session with one round, one participant per total."""
    session = Session.objects.create(game=game, is_complete=complete)
    rnd = Round.objects.create(session=session, round_number=1)
    entries = []
    for i, points in enumerate(totals):
        player = Player.objects.create(name=f'P{i} {session.pk}')
        sp = SessionPlayer.objects.create(session=session, player=player, display_order=i)
        Score.objects.create(round=rnd, session_player=sp, points=points)
        entries.append(sp)
    return session, entries


class LowestWinsEndTests(TestCase):
    def setUp(self):
        self.game = Game.objects.create(
            name='Hearts', scoring_mode=Game.ScoringMode.LOWEST, winning_score=100)

    def test_no_winner_before_anyone_reaches_the_limit(self):
        session, _ = make_session(self.game, 10, 40)
        self.assertIsNone(session.check_winner())

    def test_lowest_total_wins_once_someone_reaches_the_limit(self):
        session, (low, _) = make_session(self.game, 30, 100)
        self.assertEqual(session.check_winner(), low)

    def test_label(self):
        self.assertEqual(self.game.get_scoring_mode_display(), 'Cumulative (lowest wins)')
