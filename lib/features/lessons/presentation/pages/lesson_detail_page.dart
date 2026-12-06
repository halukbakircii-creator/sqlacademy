import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/lessons/domain/entities/lesson.dart';
import 'package:sqlacademy/features/progress/presentation/providers/progress_providers.dart';
import 'package:sqlacademy/features/tryit/presentation/pages/tryit_page.dart';

class LessonDetailPage extends ConsumerWidget {
  const LessonDetailPage({required this.lesson, super.key});

  final Lesson lesson;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final exampleQuery = lesson.exampleQuery;
    final progress = ref.watch(progressControllerProvider).value;
    final isCompleted = progress?.isLessonCompleted(lesson.id) ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(lesson.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(lesson.content, style: textTheme.bodyLarge),
          if (exampleQuery != null) ...[
            const SizedBox(height: 24),
            Text('Örnek', style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                exampleQuery,
                style: const TextStyle(fontFamily: 'monospace'),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => TryItPage(initialQuery: exampleQuery),
                ),
              ),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Try it'),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton.tonalIcon(
            onPressed: progress == null
                ? null
                : () => ref
                    .read(progressControllerProvider.notifier)
                    .toggleLesson(lesson.id),
            icon: Icon(
              isCompleted ? Icons.check_circle : Icons.check_circle_outline,
            ),
            label: Text(isCompleted ? 'Tamamlandı (geri al)' : 'Dersi tamamla'),
          ),
        ],
      ),
    );
  }
}
