import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../services/theme_service.dart';
import '../models/song.dart';
import 'library_screen.dart';
import 'settings_screen.dart';
import 'now_playing.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const LibraryScreen(),
    const NowPlayingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: Hive.box('settings').listenable(),
        builder: (context, box, _) {
          return IndexedStack(
            index: _selectedIndex,
            children: _screens,
          );
        },
      ),
      bottomNavigationBar: ValueListenableBuilder(
        valueListenable: Hive.box('settings').listenable(),
        builder: (context, box, _) {
          final themeMode = ThemeService.getThemeMode(box);
          final isDark = themeMode == 'dark' ||
              (themeMode == 'system' &&
                  MediaQuery.of(context).platformBrightness == Brightness.dark);
          return BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) => setState(() => _selectedIndex = index),
            backgroundColor: Theme.of(context).colorScheme.surface,
            selectedItemColor: Theme.of(context).colorScheme.primary,
            unselectedItemColor: Theme.of(context).colorScheme.onSurface
                .withOpacity(0.6),
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.music_library),
                label: 'Library',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.now_playing),
                label: 'Now Playing',
              ),
            ],
          );
        },
      ),
    );
  }
}
