import 'package:flutter/material.dart';
import 'package:sqlacademy/features/settings/domain/entities/app_theme_mode.dart';

extension AppThemeModeX on AppThemeMode {
  ThemeMode get flutterThemeMode => switch (this) {
        AppThemeMode.system => ThemeMode.system,
        AppThemeMode.light => ThemeMode.light,
        AppThemeMode.dark => ThemeMode.dark,
      };
}
