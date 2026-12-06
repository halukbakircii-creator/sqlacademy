import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/tryit/domain/entities/generated_database.dart';
import 'package:sqlacademy/features/tryit/domain/errors/sql_sandbox_exception.dart';
import 'package:sqlacademy/features/tryit/presentation/pages/tryit_page.dart';
import 'package:sqlacademy/features/tryit/presentation/providers/tryit_providers.dart';

/// Alan adetlerini girip örnek verili otomatik veritabanı oluşturma ekranı.
class GenerateDatabasePage extends ConsumerStatefulWidget {
  const GenerateDatabasePage({super.key});

  @override
  ConsumerState<GenerateDatabasePage> createState() =>
      _GenerateDatabasePageState();
}

class _GenerateDatabasePageState extends ConsumerState<GenerateDatabasePage> {
  final _numeric = TextEditingController(text: '3');
  final _text = TextEditingController(text: '3');
  final _rows = TextEditingController(text: '20');
  final _table = TextEditingController(text: DatabaseSpec.defaultTableName);

  bool _busy = false;
  String? _error;
  GeneratedDatabase? _result;

  @override
  void dispose() {
    _numeric.dispose();
    _text.dispose();
    _rows.dispose();
    _table.dispose();
    super.dispose();
  }

  Future<void> _generate() async {
    final numeric = int.tryParse(_numeric.text.trim());
    final text = int.tryParse(_text.text.trim());
    final rows = int.tryParse(_rows.text.trim());
    if (numeric == null || text == null || rows == null) {
      setState(() {
        _error = 'Alan ve satır adetlerini sayı olarak gir.';
        _result = null;
      });
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final database = await ref.read(generateDatabaseProvider).call(
            DatabaseSpec(
              numericCount: numeric,
              textCount: text,
              rowCount: rows,
              tableName: _table.text.trim(),
            ),
          );
      if (!mounted) return;
      setState(() {
        _result = database;
        _busy = false;
      });
    } on SqlSandboxException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.message;
        _result = null;
        _busy = false;
      });
    }
  }

  void _openInTryIt(GeneratedDatabase database) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TryItPage(initialQuery: database.defaultQuery),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final result = _result;

    return Scaffold(
      appBar: AppBar(title: const Text('Veritabanı Oluştur')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Kaç sayısal ve kaç metinsel alan istediğini gir. Uygulama, içinde '
            'örnek veriler olan bir tabloyu otomatik oluşturur; sonra Try it '
            'ekranında sorgu yazarak deneyebilirsin.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _NumberField(
                  controller: _numeric,
                  label: 'Sayısal alan',
                  helper: '0-${DatabaseSpec.maxFieldCount}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _NumberField(
                  controller: _text,
                  label: 'Metinsel alan',
                  helper: '0-${DatabaseSpec.maxFieldCount}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _NumberField(
                  controller: _rows,
                  label: 'Örnek satır sayısı',
                  helper: '1-${DatabaseSpec.maxRowCount}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _table,
                  autocorrect: false,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Tablo adı',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _busy ? null : _generate,
            icon: _busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.auto_awesome),
            label: const Text('Veritabanını Oluştur'),
          ),
          if (_error != null) ...[
            const SizedBox(height: 16),
            Card(
              color: colors.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  _error!,
                  style: TextStyle(color: colors.onErrorContainer),
                ),
              ),
            ),
          ],
          if (result != null) ...[
            const SizedBox(height: 16),
            _ResultCard(
              database: result,
              onOpen: () => _openInTryIt(result),
            ),
          ],
        ],
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.label,
    required this.helper,
  });

  final TextEditingController controller;
  final String label;
  final String helper;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        labelText: label,
        helperText: helper,
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.database, required this.onOpen});

  final GeneratedDatabase database;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.green),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Veritabanı hazır: ${database.tableName} '
                    '(${database.rowCount} satır)',
                    style: textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final column in database.columns)
                  Chip(
                    label: Text('${column.name} · ${column.type}'),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: onOpen,
              icon: const Icon(Icons.play_arrow),
              label: const Text("Try it'te aç"),
            ),
          ],
        ),
      ),
    );
  }
}
