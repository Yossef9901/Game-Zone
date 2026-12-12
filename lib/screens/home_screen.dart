import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game_model.dart';
import '../providers/games_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/game_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextEditingController _search;

  @override
  void initState() {
    super.initState();
    final games = context.read<GamesProvider>();
    _search = TextEditingController(text: games.query);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) games.loadOnce();
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GamesProvider>();
    final games = provider.visibleGames;
    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;

    return RefreshIndicator(
      onRefresh: provider.refresh,
      child: CustomScrollView(
        key: const PageStorageKey('homeScroll'),
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: _search,
                    onChanged: context.read<GamesProvider>().search,
                    decoration: const InputDecoration(
                      hintText: 'Search games',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const _DealsBanner(),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        'Browse deals',
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      PopupMenuButton<GameSort>(
                        tooltip: 'Sort deals',
                        initialValue: provider.sort,
                        onSelected: context.read<GamesProvider>().changeSort,
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: GameSort.featured,
                            child: Text('Featured'),
                          ),
                          PopupMenuItem(
                            value: GameSort.lowestPrice,
                            child: Text('Lowest price'),
                          ),
                          PopupMenuItem(
                            value: GameSort.biggestDiscount,
                            child: Text('Biggest discount'),
                          ),
                        ],
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.sort_rounded,
                                size: 19,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 4),
                              Text(switch (provider.sort) {
                                GameSort.featured => 'Featured',
                                GameSort.lowestPrice => 'Lowest price',
                                GameSort.biggestDiscount => 'Biggest discount',
                              }),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if ((!provider.hasStarted || provider.isLoading) &&
              !provider.hasGames)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CircularProgressIndicator()),
            )
          else ...[
            if (provider.error case final message?)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          Text(message, textAlign: TextAlign.center),
                          if (provider.hasGames)
                            const Text('Showing the last loaded deals.'),
                          TextButton(
                            onPressed: provider.refresh,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            if (games.isEmpty && provider.error == null)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text(
                    provider.hasGames
                        ? 'No games match your search.'
                        : 'No deals available.',
                  ),
                ),
              ),
            if (games.isNotEmpty)
              SliverToBoxAdapter(
                child: _CatalogGrid(games: games, textScale: textScale),
              ),
          ],
        ],
      ),
    );
  }
}

class _CatalogGrid extends StatelessWidget {
  const _CatalogGrid({required this.games, required this.textScale});

  final List<Game> games;
  final double textScale;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final minimum = textScale >= 1.55 ? 440 : 350;
    final columns = width < minimum
        ? 1
        : width < 620
        ? 2
        : width < 880
        ? 3
        : 4;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1024),
        child: GridView.builder(
          primary: false,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: games.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: 236 + (textScale - 1).clamp(0.0, 3.0) * 160,
          ),
          itemBuilder: (context, index) => GameCard(game: games[index]),
        ),
      ),
    );
  }
}

class _DealsBanner extends StatelessWidget {
  const _DealsBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(colors: AppTheme.bannerColors),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Steam deals',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppTheme.bannerForeground,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Live discounts from CheapShark',
                  style: TextStyle(color: AppTheme.bannerForeground),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Image.asset(
            AppTheme.logoAsset,
            width: 58,
            height: 58,
            excludeFromSemantics: true,
          ),
        ],
      ),
    );
  }
}
