import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:sqlacademy/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:sqlacademy/features/settings/domain/entities/app_theme_mode.dart';
import 'package:sqlacademy/features/settings/domain/repositories/settings_repository.dart';
import 'package:sqlacademy/features/settings/domain/usecases/get_theme_mode.dart';
import 'package:sqlacademy/features/settings/domain/usecases/set_theme_mode.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepositoryImpl(SettingsLocalDataSource()),
);

final getThemeModeProvider = Provider<GetThemeMode>(
  (ref) => GetThemeMode(ref.watch(settingsRepositoryProvider)),
);

final setThemeModeProvider = Provider<SetThemeMode>(
  (ref) => SetThemeMode(ref.watch(settingsRepositoryProvider)),
);

class ThemeModeController extends AsyncNotifier<AppThemeMode> {
  @override
  Future<AppThemeMode> build() => ref.read(getThemeModeProvider).call();

  Future<void> setMode(AppThemeMode mode) async {
    state = AsyncData(mode);
    await ref.read(setThemeModeProvider).call(mode);
  }
}

final themeModeControllerProvider =
    AsyncNotifierProvider<ThemeModeController, AppThemeMode>(
  ThemeModeController.new,
);
