import 'package:flutter_test/flutter_test.dart';
import 'package:game_zone/models/game_model.dart';
import 'package:game_zone/providers/cart_provider.dart';
import 'package:game_zone/providers/favorites_provider.dart';
import 'package:game_zone/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

const first = Game(
  id: '1',
  dealId: 'a',
  title: 'First game',
  thumbnail: null,
  salePrice: 7.99,
  normalPrice: 19.99,
  discount: 60,
);
const second = Game(
  id: '2',
  dealId: 'b',
  title: 'Second game',
  thumbnail: null,
  salePrice: 1.11,
  normalPrice: 2.22,
  discount: 50,
);
const alternateDeal = Game(
  id: '1',
  dealId: 'c',
  title: 'First game',
  thumbnail: null,
  salePrice: 3.99,
  normalPrice: 19.99,
  discount: 80,
);

void main() {
  late StorageService storage;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    storage = await StorageService.open();
  });

  test(
    'cart counts each game once and persists totals, removal, and checkout',
    () async {
      final cart = CartProvider(storage);
      await cart.add(first);
      await cart.add(alternateDeal);
      await cart.add(second);

      expect(cart.count, 2);
      expect(cart.total, 9.10);
      final restored = CartProvider(storage);
      expect(restored.games.map((game) => game.dealId), ['a', 'b']);

      await restored.remove(first.id);
      expect(CartProvider(storage).total, 1.11);
      await restored.clear();
      expect(CartProvider(storage).count, 0);
    },
  );

  test(
    'favorites notify listeners immediately and survive a new provider',
    () async {
      final favorites = FavoritesProvider(storage);
      var notifications = 0;
      favorites.addListener(() => notifications++);

      final saving = favorites.toggle(first);
      expect(favorites.contains(first.id), isTrue);
      expect(notifications, 1);
      await saving;

      final restored = FavoritesProvider(storage);
      expect(restored.games.single.title, first.title);
      await restored.toggle(alternateDeal);
      expect(FavoritesProvider(storage).games, isEmpty);
    },
  );
}
