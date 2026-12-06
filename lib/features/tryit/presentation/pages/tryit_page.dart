import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/tryit/presentation/pages/generate_database_page.dart';
import 'package:sqlacademy/features/tryit/presentation/providers/tryit_controller.dart';

class TryItPage extends ConsumerStatefulWidget {
  const TryItPage({
    this.initialQuery = 'SELECT * FROM Customers;',
    super.key,
  });

  final String initialQuery;

  @override
  ConsumerState<TryItPage> createState() => _TryItPageState();
}

class _TryItPageState extends ConsumerState<TryItPage> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initialQuery);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(tryItControllerProvider);
    final controller = ref.read(tryItControllerProvider.notifier);
    final isRunning = state.status == TryItStatus.running;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Try it'),
        actions: [
          IconButton(
            tooltip: 'Otomatik veritabanı oluştur',
            icon: const Icon(Icons.auto_awesome),
            onPressed: isRunning
                ? null
                : () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const GenerateDatabasePage(),
                      ),
                    ),
          ),
          IconButton(
            tooltip: 'Veritabanını sıfırla',
            icon: const Icon(Icons.restart_alt),
            onPressed: isRunning ? null : controller.reset,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              minLines: 5,
              maxLines: 10,
              autocorrect: false,
              enableSuggestions: false,
              keyboardType: TextInputType.multiline,
              style: const TextStyle(fontFamily: 'monospace'),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'SQL sorgunu yaz...',
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: isRunning ? null : () => controller.run(_controller.text),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Çalıştır'),
            ),
            const SizedBox(height: 16),
            Expanded(child: _ResultView(state: state)),
          ],
        ),
      ),
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.state});

  final TryItState state;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    switch (state.status) {
      case TryItStatus.idle:
        return const Center(
          child: Text('Sonucu görmek için "Çalıştır"a dokun.'),
        );
      case TryItStatus.running:
        return const Center(child: CircularProgressIndicator());
      case TryItStatus.failure:
        return SingleChildScrollView(
          child: Card(
            color: colors.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SelectableText(
                state.errorMessage ?? 'Bilinmeyen hata.',
                style: TextStyle(color: colors.onErrorContainer),
              ),
            ),
          ),
        );
      case TryItStatus.success:
        final result = state.result;
        if (result == null) return const SizedBox.shrink();
        if (!result.hasTable) {
          return Center(child: Text(result.message ?? 'Tamamlandı.'));
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${result.rows.length} satır'),
            const SizedBox(height: 8),
            Expanded(
              child: SingleChildScrollView(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: [
                      for (final column in result.columns)
                        DataColumn(label: Text(column)),
                    ],
                    rows: [
                      for (final row in result.rows)
                        DataRow(
                          cells: [
                            for (final value in row)
                              DataCell(Text(value?.toString() ?? 'NULL')),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
    }
  }
}
