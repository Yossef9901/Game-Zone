import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game_model.dart';
import '../providers/cart_provider.dart';
import '../providers/favorites_provider.dart';
import '../screens/game_details_screen.dart';
import '../utils/app_theme.dart';

class GameCard extends StatelessWidget {
  const GameCard({super.key, required this.game});

  final Game game;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () => GameDetailsScreen.open(context, game),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  GameThumbnail(game: game),
                  Positioned(
                    top: 5,
                    right: 5,
                    child: FavoriteButton(game: game),
                  ),
                  if (game.discount > 0)
                    Positioned(
                      bottom: 7,
                      left: 8,
                      child: DiscountBadge(label: game.discountLabel),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 7, 10, 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    game.ratingLabel ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  GamePrices(game: game),
                  const SizedBox(height: 5),
                  AddToCartButton(game: game, compact: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GameThumbnail extends StatelessWidget {
  const GameThumbnail({super.key, required this.game});
  final Game game;

  @override
  Widget build(BuildContext context) {
    final placeholder = ColoredBox(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Center(
        child: Image.asset(
          AppTheme.logoAsset,
          width: 40,
          height: 40,
          excludeFromSemantics: true,
        ),
      ),
    );
    final url = game.thumbnail;
    if (url == null) return placeholder;
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => placeholder,
      frameBuilder: (_, child, frame, loaded) =>
          loaded || frame != null ? child : placeholder,
    );
  }
}

class DealThumbnail extends StatelessWidget {
  const DealThumbnail({super.key, required this.game});
  final Game game;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(width: 68, height: 48, child: GameThumbnail(game: game)),
    );
  }
}

class DiscountBadge extends StatelessWidget {
  const DiscountBadge({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.green,
        borderRadius: BorderRadius.circular(7),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      child: Text(
        label,
        style: const TextStyle(
          color: AppTheme.discountForeground,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class GamePrices extends StatelessWidget {
  const GamePrices({super.key, required this.game});
  final Game game;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 7,
      runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          game.saleLabel,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        Text(
          game.normalLabel,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: 12,
            decoration: game.normalPrice != game.salePrice
                ? TextDecoration.lineThrough
                : null,
          ),
        ),
      ],
    );
  }
}

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.game});
  final Game game;

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<FavoritesProvider>().contains(game.id);
    final colors = Theme.of(context).colorScheme;
    return IconButton.filledTonal(
      tooltip: selected ? 'Remove from favorites' : 'Add to favorites',
      style: IconButton.styleFrom(backgroundColor: colors.surface),
      icon: Icon(selected ? Icons.favorite : Icons.favorite_border, size: 20),
      color: colors.primary,
      onPressed: () async {
        try {
          await context.read<FavoritesProvider>().toggle(game);
        } catch (_) {
          if (!context.mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Could not save favorites to this device.'),
            ),
          );
        }
      },
    );
  }
}

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({super.key, required this.game, this.compact = false});
  final Game game;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final inCart = context.watch<CartProvider>().contains(game.id);
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: compact
            ? ElevatedButton.styleFrom(
                minimumSize: const Size(0, 36),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                textStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              )
            : null,
        onPressed: inCart
            ? null
            : () async {
                try {
                  await context.read<CartProvider>().add(game);
                } catch (_) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Could not save the cart to this device.'),
                    ),
                  );
                }
              },
        child: Text(
          inCart ? 'In cart' : 'Add to cart',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
