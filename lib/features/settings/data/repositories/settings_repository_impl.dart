import 'package:sqlacademy/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:sqlacademy/features/settings/domain/entities/app_theme_mode.dart';
import 'package:sqlacademy/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._dataSource);

  final SettingsLocalDataSource _dataSource;

  @override
  Future<AppThemeMode> getThemeMode() => _dataSource.loadThemeMode();

  @override
  Future<void> setThemeMode(AppThemeMode mode) =>
      _dataSource.saveThemeMode(mode);
}
