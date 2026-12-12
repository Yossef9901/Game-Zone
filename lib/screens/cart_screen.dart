import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game_model.dart';
import '../providers/cart_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/game_card.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _checkingOut = false;

  Future<void> _remove(String gameId) async {
    try {
      await context.read<CartProvider>().remove(gameId);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save the cart to this device.'),
        ),
      );
    }
  }

  Future<void> _checkout(CartProvider cart) async {
    setState(() => _checkingOut = true);
    try {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Confirm order'),
          content: Text(
            'Place this order for ${Game.usd(cart.total)}? No payment will be taken.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Confirm'),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
      await cart.clear();
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Order Confirmed'),
          content: const Text('Your cart is now empty.'),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Done'),
            ),
          ],
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save the updated cart.')),
      );
    } finally {
      if (mounted) setState(() => _checkingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final games = cart.games;
    if (games.isEmpty) {
      return Center(
        child: Text(
          'Your cart is empty.',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final summary = Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Total · ${Game.usd(cart.total)}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              CustomButton(
                label: 'Checkout',
                icon: Icons.receipt_long_outlined,
                onPressed: _checkingOut ? null : () => _checkout(cart),
              ),
            ],
          ),
        );
        final shortLayout = constraints.maxHeight < 270;
        final list = ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: games.length + (shortLayout ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == games.length) return summary;
            final game = games[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: DealThumbnail(game: game),
                  title: Text(game.title),
                  subtitle: Text(game.saleLabel),
                  trailing: IconButton(
                    tooltip: 'Remove from cart',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _remove(game.id),
                  ),
                ),
              ),
            );
          },
        );
        if (shortLayout) return list;
        return Column(
          children: [
            Expanded(child: list),
            summary,
          ],
        );
      },
    );
  }
}
