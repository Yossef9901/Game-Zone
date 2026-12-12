import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/game_model.dart';
import '../routes/app_router.dart';
import '../widgets/game_card.dart';

class GameDetailsScreen extends StatelessWidget {
  const GameDetailsScreen({super.key, required this.game});
  final Game game;

  static void open(BuildContext context, Game game) {
    context.pushNamed<void>(
      AppRoutes.details,
      pathParameters: {'id': game.id},
      extra: game,
    );
  }

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.goNamed(AppRoutes.home),
        ),
        title: const Text('Game details'),
        actions: [
          FavoriteButton(game: game),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: AspectRatio(
                aspectRatio: 2.4,
                child: GameThumbnail(game: game),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              game.title,
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Steam price · USD', style: TextStyle(color: muted)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 12,
                      runSpacing: 5,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        GamePrices(game: game),
                        DiscountBadge(label: game.discountLabel),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (game.steamRating != null)
                      Text('Steam user reviews: ${game.steamRating}%'),
                    if (game.steamRatingText case final review?)
                      Text(review, style: TextStyle(color: muted)),
                    if (game.metacriticScore case final score?)
                      Text('Metacritic: $score/100'),
                    const SizedBox(height: 8),
                    Text(
                      'CheapShark game ID: ${game.id}',
                      style: TextStyle(color: muted),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            AddToCartButton(game: game),
          ],
        ),
      ),
    );
  }
}
