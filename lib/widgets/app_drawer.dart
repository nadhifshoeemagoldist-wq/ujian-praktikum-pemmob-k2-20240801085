import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lost_item_provider.dart';
import '../l10n/app_localization.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);
    final provider = Provider.of<LostItemProvider>(context);

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            accountName: const Text(
              '#085 | Nadhif Shoeema Goldist',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            accountEmail: const Text('NIM: 20240801085 | Paket 3 (Set B)'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.onPrimary,
              child: Text(
                '085',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: Text(loc.translate('appTitle')),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/home');
            },
          ),
          ListTile(
            leading: const Icon(Icons.add_location_alt),
            title: Text(loc.translate('reportItem')),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/add_report');
            },
          ),
          ListTile(
            leading: const Icon(Icons.analytics_outlined),
            title: Text(loc.translate('summaryTitle')),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/summary');
            },
          ),
          const Divider(),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: Text(loc.translate('darkMode')),
            value: provider.isDarkMode,
            onChanged: (val) {
              provider.toggleTheme();
            },
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(loc.translate('language')),
            subtitle: Text(provider.currentLocale.languageCode.toUpperCase()),
            trailing: PopupMenuButton<String>(
              onSelected: (lang) {
                provider.setLocale(Locale(lang));
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'id', child: Text('Bahasa Indonesia')),
                const PopupMenuItem(value: 'en', child: Text('English')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
