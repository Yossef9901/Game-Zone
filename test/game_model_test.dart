import 'package:flutter_test/flutter_test.dart';
import 'package:game_zone/models/game_model.dart';

void main() {
  test('parses CheapShark string prices, ratings, and encoded deal IDs', () {
    final game = Game.fromJson({
      'gameID': '97082',
      'dealID': 'abc%2Fdef%3D',
      'title': 'Call of Juarez: Gunslinger',
      'thumb': 'https://example.com/thumb.jpg',
      'salePrice': '0.00',
      'normalPrice': '14.99',
      'savings': '100.000000',
      'steamRatingCount': '10301',
      'steamRatingPercent': '94',
      'steamRatingText': 'Very Positive',
      'metacriticScore': '79',
    });

    expect(game.id, '97082');
    expect(game.dealId, 'abc%2Fdef%3D');
    expect(game.salePrice, 0);
    expect(game.normalPrice, 14.99);
    expect(game.discount, 100);
    expect(game.steamRating, 94);
    expect(game.metacriticScore, 79);
    expect(Game.fromJson(game.toJson()).toJson(), game.toJson());
  });

  test('supports numeric prices and unavailable ratings or thumbnail', () {
    final game = Game.fromJson({
      'gameID': 7,
      'dealID': 'deal-7',
      'title': 'Test deal',
      'salePrice': 5,
      'normalPrice': 10.0,
      'steamRatingCount': '0',
      'steamRatingPercent': '0',
      'metacriticScore': '0',
    });

    expect(game.id, '7');
    expect(game.discount, 50);
    expect(game.thumbnail, isNull);
    expect(game.ratingLabel, isNull);
  });

  test('rejects a deal with a missing price', () {
    expect(
      () => Game.fromJson({'gameID': '1', 'dealID': '1', 'title': 'Deal'}),
      throwsFormatException,
    );
  });
}
