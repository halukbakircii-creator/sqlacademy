import 'package:sqlacademy/features/settings/domain/entities/app_theme_mode.dart';
import 'package:sqlacademy/features/settings/domain/repositories/settings_repository.dart';

class SetThemeMode {
  const SetThemeMode(this._repository);

  final SettingsRepository _repository;

  Future<void> call(AppThemeMode mode) => _repository.setThemeMode(mode);
}
