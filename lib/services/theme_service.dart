import 'package:hive/hive.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final Map<String, ColorScheme> _colorSchemes = {
    'default': const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF6200EE),
      onPrimary: Colors.white,
      secondary: Color(0xFF03DAC6),
      onSecondary: Colors.black,
      surface: Color(0xFFF5F5F5),
      onSurface: Colors.black87,
      background: Colors.white,
      onBackground: Colors.black,
      error: Color(0xFFB00020),
      onError: Colors.white,
    ),
    'ocean': const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF00695C),
      onPrimary: Colors.white,
      secondary: Color(0xFF4DB6AC),
      onSecondary: Colors.black,
      surface: Color(0xFFE0F2F1),
      onSurface: Colors.black87,
      background: Colors.white,
      onBackground: Colors.black,
      error: Color(0xFFB00020),
      onError: Colors.white,
    ),
    'sunset': const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFFBF360C),
      onPrimary: Colors.white,
      secondary: Color(0xFFFF8A65),
      onSecondary: Colors.black,
      surface: Color(0xFFFFEDE2),
      onSurface: Colors.black87,
      background: Colors.white,
      onBackground: Colors.black,
      error: Color(0xFFB00020),
      onError: Colors.white,
    ),
    'forest': const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF2E7D32),
      onPrimary: Colors.white,
      secondary: Color(0xFF81C784),
      onSecondary: Colors.black,
      surface: Color(0xFFE8F5E9),
      onSurface: Colors.black87,
      background: Colors.white,
      onBackground: Colors.black,
      error: Color(0xFFB00020),
      onError: Colors.white,
    ),
    'midnight': const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF1A237E),
      onPrimary: Colors.white,
      secondary: Color(0xFF7986CB),
      onSecondary: Colors.black,
      surface: Color(0xFFF0F0FF),
      onSurface: Colors.black87,
      background: Colors.white,
      onBackground: Colors.black,
      error: Color(0xFFB00020),
      onError: Colors.white,
    ),
    'crimson': const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFFC62828),
      onPrimary: Colors.white,
      secondary: Color(0xFFEF5350),
      onSecondary: Colors.black,
      surface: Color(0xFFFFEBEE),
      onSurface: Colors.black87,
      background: Colors.white,
      onBackground: Colors.black,
      error: Color(0xFFB00020),
      onError: Colors.white,
    ),
    'purple': const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF7B1FA2),
      onPrimary: Colors.white,
      secondary: Color(0xFFCE93D8),
      onSecondary: Colors.black,
      surface: Color(0xFFF3E5F5),
      onSurface: Colors.black87,
      background: Colors.white,
      onBackground: Colors.black,
      error: Color(0xFFB00020),
      onError: Colors.white,
    ),
    'amber': const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFFF57F17),
      onPrimary: Colors.white,
      secondary: Color(0xFFFFD54F),
      onSecondary: Colors.black,
      surface: Color(0xFFFFF8E1),
      onSurface: Colors.black87,
      background: Colors.white,
      onBackground: Colors.black,
      error: Color(0xFFB00020),
      onError: Colors.white,
    ),
  };

  static final Map<String, ColorScheme> _darkColorSchemes = {
    'default': const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF3700B3),
      onPrimary: Colors.white,
      secondary: Color(0xFF03DAC6),
      onSecondary: Colors.black,
      surface: Color(0xFF121212),
      onSurface: Colors.white,
      background: Color(0xFF121212),
      onBackground: Colors.white,
      error: Color(0xFFCF6679),
      onError: Colors.black,
    ),
    'ocean': const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF00796B),
      onPrimary: Colors.white,
      secondary: Color(0xFF4DB6AC),
      onSecondary: Colors.black,
      surface: Color(0xFF0A1F1E),
      onSurface: Colors.white,
      background: Color(0xFF051A19),
      onBackground: Colors.white,
      error: Color(0xFFCF6679),
      onError: Colors.black,
    ),
    'sunset': const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFE64A19),
      onPrimary: Colors.white,
      secondary: Color(0xFFFF8A65),
      onSecondary: Colors.black,
      surface: Color(0xFF1C1514),
      onSurface: Colors.white,
      background: Color(0xFF170E0D),
      onBackground: Colors.white,
      error: Color(0xFFCF6679),
      onError: Colors.black,
    ),
    'forest': const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF388E3C),
      onPrimary: Colors.white,
      secondary: Color(0xFF81C784),
      onSecondary: Colors.black,
      surface: Color(0xFF0F1E14),
      onSurface: Colors.white,
      background: Color(0xFF0B190F),
      onBackground: Colors.white,
      error: Color(0xFFCF6679),
      onError: Colors.black,
    ),
    'midnight': const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF5C6BC0),
      onPrimary: Colors.white,
      secondary: Color(0xFF7986CB),
      onSecondary: Colors.black,
      surface: Color(0xFF1A1A2E),
      onSurface: Colors.white,
      background: Color(0xFF151624),
      onBackground: Colors.white,
      error: Color(0xFFCF6679),
      onError: Colors.black,
    ),
    'crimson': const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFEF5350),
      onPrimary: Colors.white,
      secondary: Color(0xFFEF9A9A),
      onSecondary: Colors.black,
      surface: Color(0xFF1E0B0B),
      onSurface: Colors.white,
      background: Color(0xFF190B0B),
      onBackground: Colors.white,
      error: Color(0xFFCF6679),
      onError: Colors.black,
    ),
    'purple': const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFBB86FC),
      onPrimary: Colors.black,
      secondary: Color(0xFFCE93D8),
      onSecondary: Colors.black,
      surface: Color(0xFF1E0A2E),
      onSurface: Colors.white,
      background: Color(0xFF190A26),
      onBackground: Colors.white,
      error: Color(0xFFCF6679),
      onError: Colors.black,
    ),
    'amber': const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFFFFB300),
      onPrimary: Colors.black,
      secondary: Color(0xFFFFD54F),
      onSecondary: Colors.black,
      surface: Color(0xFF1E1B0B),
      onSurface: Colors.white,
      background: Color(0xFF18160A),
      onBackground: Colors.white,
      error: Color(0xFFCF6679),
      onError: Colors.black,
    ),
  };

  static final List<String> themeNames = [
    'default', 'ocean', 'sunset', 'forest', 'midnight', 'crimson', 'purple', 'amber',
  ];

  static ThemeData lightTheme(String themeName) {
    final colorScheme = _colorSchemes[themeName] ?? _colorSchemes['default']!;
    return ThemeData.light().copyWith(
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
      ),
      scaffoldBackgroundColor: colorScheme.surface,
      cardTheme: CardTheme(
        color: colorScheme.surface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      listTileTheme: ListTileThemeData(
        tileColor: colorScheme.surface.withOpacity(0.5),
        selectedTileColor: colorScheme.primary.withOpacity(0.1),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline.withOpacity(0.3)),
        ),
      ),
    );
  }

  static ThemeData darkTheme(String themeName) {
    final colorScheme = _darkColorSchemes[themeName] ?? _darkColorSchemes['default']!;
    return ThemeData.dark().copyWith(
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
      ),
      scaffoldBackgroundColor: colorScheme.surface,
      cardTheme: CardTheme(
        color: colorScheme.surface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      listTileTheme: ListTileThemeData(
        tileColor: colorScheme.surface.withOpacity(0.5),
        selectedTileColor: colorScheme.primary.withOpacity(0.1),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline.withOpacity(0.3)),
        ),
      ),
    );
  }
}

class ThemeService {
  static const _themeNameKey = 'themeName';
  static const _themeModeKey = 'themeMode';
  static const _accentColorKey = 'accentColor';
  static const _customColorKey = 'customColor';

  static Future<void> saveThemeName(String name) async {
    final box = Hive.box('settings');
    await box.put(_themeNameKey, name);
  }

  static String getThemeName(Box box) =>
      box.get(_themeNameKey, defaultValue: 'default') as String;

  static Future<void> saveThemeMode(String mode) async {
    final box = Hive.box('settings');
    await box.put(_themeModeKey, mode);
  }

  static String getThemeMode(Box box) =>
      box.get(_themeModeKey, defaultValue: 'system') as String;

  static Future<void> saveCustomColor(Color color) async {
    final box = Hive.box('settings');
    await box.put(_customColorKey, color.value);
  }

  static Color getCustomColor(Box box) {
    final value = box.get(_customColorKey, defaultValue: 0xFF6200EE) as int;
    return Color(value);
  }
}
