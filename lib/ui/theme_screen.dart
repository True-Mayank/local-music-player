import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import '../services/theme_service.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({super.key});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  late String _selectedTheme;
  Color _customColor = Colors.blue;

  @override
  void initState() {
    super.initState();
    _selectedTheme = '';
    _customColor = Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box('settings').listenable(),
      builder: (context, box, _) {
        _selectedTheme = ThemeService.getThemeName(box);
        _customColor = ThemeService.getCustomColor(box);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Theme'),
            centerTitle: false,
          ),
          body: ListView(
            children: [
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Theme Colors',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AppTheme.themeNames.map((themeName) {
                  final isSelected = _selectedTheme == themeName;
                  return ChoiceChip(
                    label: Text(themeName[0].toUpperCase() + themeName.substring(1)),
                    selected: isSelected,
                    onSelected: (_) {
                      ThemeService.saveThemeName(themeName);
                      setState(() => _selectedTheme = themeName);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.color_lens),
                title: const Text('Custom Accent Color'),
                subtitle: const Text('Choose a custom accent color'),
                trailing: CircleAvatar(
                  backgroundColor: _customColor,
                ),
                onTap: () {
                  _showColorPicker(context);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.reset_settings),
                title: const Text('Reset to Default'),
                subtitle: const Text('Reset theme to default settings'),
                onTap: () {
                  ThemeService.saveThemeName('default');
                  ThemeService.saveCustomColor(const Color(0xFF6200EE));
                  setState(() {
                    _selectedTheme = 'default';
                    _customColor = const Color(0xFF6200EE);
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showColorPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Pick a Color'),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: _customColor,
              onColorChanged: (color) {
                setState(() => _customColor = color);
              },
              showLabel: true,
              pickerAreaHeightPercent: 0.8,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                ThemeService.saveCustomColor(_customColor);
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
