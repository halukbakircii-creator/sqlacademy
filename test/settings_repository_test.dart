import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqlacademy/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:sqlacademy/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:sqlacademy/features/settings/domain/entities/app_theme_mode.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  SettingsRepositoryImpl createRepository() =>
      SettingsRepositoryImpl(SettingsLocalDataSource());

  test('varsayılan tema sistemdir', () async {
    SharedPreferences.setMockInitialValues({});
    expect(await createRepository().getThemeMode(), AppThemeMode.system);
  });

  test('seçilen tema kaydedilir', () async {
    SharedPreferences.setMockInitialValues({});
    final repository = createRepository();

    await repository.setThemeMode(AppThemeMode.dark);

    expect(await repository.getThemeMode(), AppThemeMode.dark);
  });

  test('bozuk kayıt varsa sisteme döner', () async {
    SharedPreferences.setMockInitialValues({'theme_mode': 'pembe'});
    expect(await createRepository().getThemeMode(), AppThemeMode.system);
  });
}
