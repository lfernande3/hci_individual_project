import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/navigation_provider.dart';
import '../../core/theme/colors.dart';

/// Settings page for app configuration
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          const _ThemeSection(),
          const Divider(),
          const _NavigationSection(),
          const Divider(),
          const _AboutSection(),
        ],
      ),
    );
  }
}

class _ThemeSection extends StatelessWidget {
  const _ThemeSection();

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return ExpansionTile(
          leading: const Icon(Icons.palette, color: AppColors.primary),
          title: const Text('Appearance'),
          subtitle: Text('Theme: ${themeProvider.themeModeDisplayName}'),
          children: [
            RadioListTile<ThemeMode>(
              title: const Text('Light'),
              value: ThemeMode.light,
              groupValue: themeProvider.themeMode,
              onChanged: (value) {
                if (value != null) {
                  themeProvider.setThemeMode(value);
                }
              },
            ),
            RadioListTile<ThemeMode>(
              title: const Text('Dark'),
              value: ThemeMode.dark,
              groupValue: themeProvider.themeMode,
              onChanged: (value) {
                if (value != null) {
                  themeProvider.setThemeMode(value);
                }
              },
            ),
            RadioListTile<ThemeMode>(
              title: const Text('System'),
              value: ThemeMode.system,
              groupValue: themeProvider.themeMode,
              onChanged: (value) {
                if (value != null) {
                  themeProvider.setThemeMode(value);
                }
              },
            ),
          ],
        );
      },
    );
  }
}

class _NavigationSection extends StatelessWidget {
  const _NavigationSection();

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationProvider>(
      builder: (context, navigationProvider, child) {
        return ExpansionTile(
          leading: const Icon(Icons.navigation, color: AppColors.primary),
          title: const Text('Navigation'),
          subtitle: Text('${navigationProvider.items.length} items configured'),
          children: [
            ListTile(
              title: const Text('Customize Bottom Navigation'),
              subtitle: const Text('Add, remove, or reorder navigation items'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navigate to navbar customization page
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Navbar customization coming soon'),
                  ),
                );
              },
            ),
            ListTile(
              title: const Text('Reset to Default'),
              subtitle: const Text('Restore default navigation layout'),
              trailing: const Icon(Icons.restore),
              onTap: () {
                navigationProvider.resetToDefault();
              },
            ),
          ],
        );
      },
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection();

  @override
  Widget build(BuildContext context) {
    return const ExpansionTile(
      leading: Icon(Icons.info, color: AppColors.primary),
      title: Text('About'),
      subtitle: Text('App information and support'),
      children: [
        ListTile(
          title: Text('Version'),
          subtitle: Text('1.0.0'),
        ),
        ListTile(
          title: Text('City University of Hong Kong'),
          subtitle: Text('Official mobile application'),
        ),
        ListTile(
          title: Text('Contact Support'),
          subtitle: Text('help@cityu.edu.hk'),
          trailing: Icon(Icons.email),
        ),
      ],
    );
  }
}
