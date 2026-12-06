import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlacademy/features/settings/domain/entities/app_theme_mode.dart';

class SettingsLocalDataSource {
  static const String _themeKey = 'theme_mode';

  Future<AppThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_themeKey);
    return AppThemeMode.values.where((m) => m.name == stored).firstOrNull ??
        AppThemeMode.system;
  }

  Future<void> saveThemeMode(AppThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.name);
  }
}
