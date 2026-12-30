from django.test import TestCase
from django.urls import reverse
from django.utils import timezone

from games.models import Game
from players.models import Player
from scoring.models import Round, Score, Session, SessionPlayer
from scoring.tests import make_session


class ZeroAndLossesTests(TestCase):
    """A score of 0 is a real score, common when the lowest total wins."""

    def setUp(self):
        self.game = Game.objects.create(name='Golf', scoring_mode=Game.ScoringMode.LOWEST)
        session, (self.winner, self.loser) = make_session(self.game, 0, 7, complete=True)
        session.winner = self.winner.display_name
        session.ended_at = timezone.now()
        session.save()

    def cell(self, response, value):
        self.assertRegex(response.content.decode(), rf'>\s*{value}\s*<')

    def test_game_list_shows_best_score_of_zero(self):
        html = self.client.get(reverse('stats:games')).content.decode()
        self.assertNotIn('—', html.split('<tbody')[1])

    def test_game_detail_shows_best_score_of_zero(self):
        response = self.client.get(reverse('stats:game_detail', args=[self.game.pk]))
        self.assertRegex(response.content.decode(), r'text-green-700">0</p>')

    def test_player_detail_shows_best_of_zero_and_counts_losses(self):
        for entry, losses in ((self.winner, 0), (self.loser, 1)):
            html = self.client.get(
                reverse('stats:player_detail', args=[entry.player.pk])).content.decode()
            self.assertRegex(html, rf'>{losses}</p>\s*<p[^>]*>Losses<')
        html = self.client.get(
            reverse('stats:player_detail', args=[self.winner.player.pk])).content.decode()
        self.assertNotIn('—', html.split('<tbody')[1])


class GameTotalRecordsTests(TestCase):
    """Best and worst are a player's total for a whole game, not one round."""

    def setUp(self):
        self.game = Game.objects.create(name='Five Crowns', scoring_mode=Game.ScoringMode.LOWEST)
        # Two games of two rounds. Totals: 62 and 90, then 100 and 258.
        self.entries = []
        for first, second in (((0, 17), (62, 73)), ((40, 200), (60, 58))):
            session, entries = make_session(self.game, *first, complete=True)
            rnd = Round.objects.create(session=session, round_number=2)
            for entry, points in zip(entries, second):
                Score.objects.create(round=rnd, session_player=entry, points=points)
            self.entries += entries

    def assert_records(self, row):
        low, high = self.entries[0], self.entries[3]
        self.assertEqual((row['best_score'], row['best_by']), (62, low.display_name))
        self.assertEqual((row['worst_score'], row['worst_by']), (258, high.display_name))
        self.assertEqual(row['avg_score'], 127.5)

    def test_game_list(self):
        response = self.client.get(reverse('stats:games'))
        self.assert_records(response.context['game_stats'][0])
        self.assertContains(response, self.entries[3].display_name)

    def test_game_detail(self):
        response = self.client.get(reverse('stats:game_detail', args=[self.game.pk]))
        self.assert_records(response.context)
        self.assertContains(response, self.entries[3].display_name)


class BestGameTests(TestCase):
    """The best game is the one the player wins most often, by percentage."""

    def setUp(self):
        self.player = Player.objects.create(name='Ada')

    def play(self, name, *results):
        game, _ = Game.objects.get_or_create(name=name)
        for won in results:
            session = Session.objects.create(
                game=game, is_complete=True, winner='Ada' if won else 'Someone else')
            SessionPlayer.objects.create(session=session, player=self.player)

    def best(self):
        response = self.client.get(reverse('stats:players'))
        return response.context['player_stats'][0]['best_game']

    def test_highest_win_percentage_beats_most_played(self):
        self.play('Nertz', True, False, False, False)
        self.play('Sequence', True, False)
        self.assertEqual(self.best(), 'Sequence')

    def test_tied_percentages_list_every_game(self):
        self.play('Sequence', True, True)
        self.play('Nertz', True)
        self.assertEqual(self.best(), 'Nertz, Sequence')

    def test_players_can_share_a_best_game(self):
        other = Player.objects.create(name='Bea')
        self.play('Nertz', True)
        session = Session.objects.create(
            game=Game.objects.get(name='Nertz'), is_complete=True, winner='Bea')
        SessionPlayer.objects.create(session=session, player=other)
        rows = self.client.get(reverse('stats:players')).context['player_stats']
        self.assertEqual([r['best_game'] for r in rows], ['Nertz', 'Nertz'])

    def test_column_title(self):
        self.play('Nertz', True)
        self.assertContains(self.client.get(reverse('stats:players')), '>Best Game</th>')

    def test_no_best_game_without_a_win(self):
        self.play('Nertz', False, False)
        self.assertIsNone(self.best())

    def test_by_game_table_is_sorted_by_win_percentage(self):
        self.play('Nertz', True, False, False, False)
        self.play('Sequence', True)
        self.play('Flip 7', True, False)
        self.play('Golf', True, True, False, False)
        response = self.client.get(reverse('stats:player_detail', args=[self.player.pk]))
        self.assertEqual(
            [row['game'] for row in response.context['game_breakdown']],
            ['Sequence', 'Golf', 'Flip 7', 'Nertz'])

    def worst(self):
        response = self.client.get(reverse('stats:players'))
        return response.context['player_stats'][0]['worst_game']

    def test_worst_game_is_the_lowest_win_percentage(self):
        self.play('Nertz', True, False, False, False)
        self.play('Sequence', False)
        self.play('Golf', True)
        self.assertEqual(self.worst(), 'Sequence')

    def test_worst_game_tie_goes_to_most_sessions(self):
        self.play('Nertz', False)
        self.play('Sequence', False, False, False)
        self.assertEqual(self.worst(), 'Sequence')

    def test_worst_game_lists_games_still_tied(self):
        self.play('Sequence', False, False)
        self.play('Nertz', False, False)
        self.assertEqual(self.worst(), 'Nertz, Sequence')

    def test_worst_game_column_title(self):
        self.play('Nertz', True)
        self.assertContains(self.client.get(reverse('stats:players')), '>Worst Game</th>')
