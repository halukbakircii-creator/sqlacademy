import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/progress/presentation/providers/progress_providers.dart';
import 'package:sqlacademy/features/settings/domain/entities/app_theme_mode.dart';
import 'package:sqlacademy/features/settings/presentation/providers/settings_providers.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final mode =
        ref.watch(themeModeControllerProvider).value ?? AppThemeMode.system;

    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Tema', style: textTheme.titleMedium),
          const SizedBox(height: 12),
          SegmentedButton<AppThemeMode>(
            segments: const [
              ButtonSegment(
                value: AppThemeMode.system,
                label: Text('Sistem'),
                icon: Icon(Icons.brightness_auto),
              ),
              ButtonSegment(
                value: AppThemeMode.light,
                label: Text('Açık'),
                icon: Icon(Icons.light_mode),
              ),
              ButtonSegment(
                value: AppThemeMode.dark,
                label: Text('Koyu'),
                icon: Icon(Icons.dark_mode),
              ),
            ],
            selected: {mode},
            onSelectionChanged: (selection) => ref
                .read(themeModeControllerProvider.notifier)
                .setMode(selection.first),
          ),
          const SizedBox(height: 32),
          Text('Veri', style: textTheme.titleMedium),
          const SizedBox(height: 4),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.delete_outline),
            title: const Text('İlerlemeyi sıfırla'),
            subtitle: const Text(
              'Tamamlanan dersler ve quiz skorları silinir.',
            ),
            onTap: () => _confirmReset(context, ref),
          ),
          const Divider(),
          const AboutListTile(
            icon: Icon(Icons.info_outline),
            applicationName: 'SQL Server Academy',
            applicationVersion: '1.0.0',
            applicationLegalese: '© 2026 Haluk Bakirci',
            aboutBoxChildren: [
              Padding(
                padding: EdgeInsets.only(top: 16),
                child: Text(
                  "Try it editörü SQL Server'a değil, telefondaki SQLite'a "
                  'bağlanır. Stored Procedure, Trigger ve Transaction gibi '
                  'konular anlatım ve quiz ile işlenir.',
                ),
              ),
            ],
            child: Text('Hakkında'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmReset(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('İlerleme sıfırlansın mı?'),
        content: const Text(
          'Tamamlanan dersler ve quiz skorların silinecek. '
          'Bu işlem geri alınamaz.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Sıfırla'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    await ref.read(progressControllerProvider.notifier).reset();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('İlerleme sıfırlandı.')),
    );
  }
}
