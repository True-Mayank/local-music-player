import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../services/theme_service.dart';
import 'theme_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box('settings').listenable(),
      builder: (context, box, _) {
        final themeMode = ThemeService.getThemeMode(box);
        final themeName = ThemeService.getThemeName(box);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
            centerTitle: false,
          ),
          body: ListView(
            children: [
              ListTile(
                leading: const Icon(Icons.brightness_6),
                title: const Text('Theme'),
                subtitle: Text(themeName[0].toUpperCase() + themeName.substring(1)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ThemeScreen()),
                  );
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.brightness_7),
                title: const Text('Theme Mode'),
                subtitle: Text(themeMode[0].toUpperCase() + themeMode.substring(1)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showThemeModeDialog(context, box);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('About'),
                subtitle: const Text('Local Music Player v1.0.0'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'Local Music Player',
                    applicationVersion: '1.0.0',
                    description: 'A local-only music player that plays device audio files.',
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showThemeModeDialog(BuildContext context, Box box) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        String selectedMode = ThemeService.getThemeMode(box);
        return AlertDialog(
          title: const Text('Theme Mode'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: const Text('Light'),
                value: 'light',
                groupValue: selectedMode,
                onChanged: (value) {
                  selectedMode = value!;
                },
              ),
              RadioListTile<String>(
                title: const Text('Dark'),
                value: 'dark',
                groupValue: selectedMode,
                onChanged: (value) {
                  selectedMode = value!;
                },
              ),
              RadioListTile<String>(
                title: const Text('System'),
                value: 'system',
                groupValue: selectedMode,
                onChanged: (value) {
                  selectedMode = value!;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                ThemeService.saveThemeMode(selectedMode);
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
