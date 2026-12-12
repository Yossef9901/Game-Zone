import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key, required this.navigation});

  final StatefulNavigationShell navigation;
  static const _titles = ['GameZone', 'Favorites', 'Your cart', 'Profile'];

  @override
  Widget build(BuildContext context) {
    final index = navigation.currentIndex;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            if (index == 0) ...[
              Icon(Icons.sports_esports_rounded, color: colors.primary),
              const SizedBox(width: 9),
            ],
            Flexible(
              child: Text(
                _titles[index],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) => IconButton(
              tooltip: 'Cart (${cart.count})',
              onPressed: () => navigation.goBranch(2),
              icon: Badge(
                isLabelVisible: cart.count > 0,
                label: ExcludeSemantics(child: Text('${cart.count}')),
                child: child!,
              ),
            ),
            child: const Icon(Icons.shopping_cart_outlined),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(top: false, child: navigation),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (index) => navigation.goBranch(index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
