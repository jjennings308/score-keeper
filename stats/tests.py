from django.test import TestCase
from django.urls import reverse
from django.utils import timezone

from games.models import Game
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

    def test_player_list_shows_best_total_of_zero(self):
        html = self.client.get(reverse('stats:players')).content.decode()
        self.assertNotIn('—', html.split('<tbody')[1])

    def test_player_detail_shows_best_of_zero_and_counts_losses(self):
        for entry, losses in ((self.winner, 0), (self.loser, 1)):
            html = self.client.get(
                reverse('stats:player_detail', args=[entry.player.pk])).content.decode()
            self.assertRegex(html, rf'>{losses}</p>\s*<p[^>]*>Losses<')
        html = self.client.get(
            reverse('stats:player_detail', args=[self.winner.player.pk])).content.decode()
        self.assertNotIn('—', html.split('<tbody')[1])
