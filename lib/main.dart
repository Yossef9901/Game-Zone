import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/games_provider.dart';
import 'providers/session_provider.dart';
import 'providers/theme_provider.dart';
import 'routes/app_router.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const GameZoneApp());
}

class GameZoneApp extends StatefulWidget {
  const GameZoneApp({super.key, this.api, this.initialLocation});

  final ApiService? api;
  final String? initialLocation;

  @override
  State<GameZoneApp> createState() => _GameZoneAppState();
}

class _GameZoneAppState extends State<GameZoneApp> {
  final _session = SessionProvider();
  final _theme = ThemeProvider();
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(
      _session,
      onRestore: _restore,
      initialLocation: widget.initialLocation ?? '/',
    );
  }

  Future<void> _restore() async {
    final storage = await StorageService.open();
    if (!mounted) return;

    // Restore the theme before the session sends the router past the splash screen.
    _theme.restore(storage);
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (mounted) _session.restore(storage);
  }

  @override
  void dispose() {
    _router.dispose();
    _theme.dispose();
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _session),
        ChangeNotifierProvider.value(value: _theme),
        // These stores are created lazily, after the router has restored the session.
        ChangeNotifierProvider(create: (_) => CartProvider(_session.storage)),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(_session.storage),
        ),
        ChangeNotifierProvider(
          create: (_) => GamesProvider(widget.api ?? ApiService()),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, child) => MaterialApp.router(
          title: 'GameZone – Gaming Store',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: theme.mode,
          routerConfig: _router,
        ),
      ),
    );
  }
}





