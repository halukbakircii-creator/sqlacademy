import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/core/theme/app_theme.dart';
import 'package:sqlacademy/features/home/presentation/pages/home_page.dart';
import 'package:sqlacademy/features/settings/domain/entities/app_theme_mode.dart';
import 'package:sqlacademy/features/settings/presentation/mappers/app_theme_mode_x.dart';
import 'package:sqlacademy/features/settings/presentation/providers/settings_providers.dart';

class SqlAcademyApp extends ConsumerWidget {
  const SqlAcademyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode =
        ref.watch(themeModeControllerProvider).value ?? AppThemeMode.system;

    return MaterialApp(
      title: 'SQL Server Academy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: mode.flutterThemeMode,
      home: const HomePage(),
    );
  }
}
