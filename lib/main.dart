import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'services/theme_service.dart';
import 'services/library_service.dart';
import 'services/audio_service.dart';
import 'models/song.dart';
import 'ui/home_screen.dart';
import 'ui/library_screen.dart';
import 'ui/settings_screen.dart';
import 'ui/theme_screen.dart';
import 'ui/now_playing.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('settings');
  await Hive.openBox('library');
  runApp(const LocalMusicPlayerApp());
}

class LocalMusicPlayerApp extends StatelessWidget {
  const LocalMusicPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box('settings').listenable(),
      builder: (context, box, _) {
        final themeMode = box.get('themeMode', defaultValue: 'system');
        return MaterialApp(
          title: 'Local Music Player',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _parseThemeMode(themeMode),
          home: const HomeScreen(),
          routes: {
            '/library': (context) => const LibraryScreen(),
            '/settings': (context) => const SettingsScreen(),
            '/theme': (context) => const ThemeScreen(),
            '/nowplaying': (context) => const NowPlayingScreen(),
          },
        );
      },
    );
  }

  ThemeMode _parseThemeMode(String mode) {
    switch (mode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
