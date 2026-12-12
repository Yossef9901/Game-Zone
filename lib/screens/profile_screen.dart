import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/session_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _busy = false;
  bool _savingTheme = false;

  Future<void> _logout() async {
    setState(() => _busy = true);
    try {
      await context.read<SessionProvider>().signOut();
    } catch (_) {
      if (mounted) _message('Could not sign out. Try again.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _changeTheme(bool dark) async {
    setState(() => _savingTheme = true);
    try {
      await context.read<ThemeProvider>().setDark(dark);
    } catch (_) {
      if (mounted) _message('Could not save your appearance preference.');
    } finally {
      if (mounted) setState(() => _savingTheme = false);
    }
  }

  void _message(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionProvider>();
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dark = context.watch<ThemeProvider>().isDark;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: colors.primaryContainer,
              child: Icon(
                Icons.person_outline,
                color: colors.onPrimaryContainer,
              ),
            ),
            title: Text(session.isGuest ? 'Guest' : session.email ?? ''),
            subtitle: Text(
              session.isGuest ? 'Guest session' : 'Signed in on this device',
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: SwitchListTile(
            secondary: Icon(
              dark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            ),
            title: const Text('Dark mode'),
            value: dark,
            onChanged: _savingTheme ? null : _changeTheme,
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About GameZone', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                const Text(
                  'GameZone is a university Flutter project for browsing Steam deals.',
                ),
                const SizedBox(height: 12),
                Text(
                  'Prices and ratings provided by CheapShark · cheapshark.com',
                  style: TextStyle(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        CustomButton(
          label: 'Log out',
          icon: Icons.logout,
          onPressed: _busy ? null : _logout,
        ),
      ],
    );
  }
}
