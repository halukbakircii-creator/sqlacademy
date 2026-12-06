import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/lessons/domain/entities/lesson.dart';
import 'package:sqlacademy/features/lessons/presentation/pages/lesson_detail_page.dart';
import 'package:sqlacademy/features/lessons/presentation/providers/lesson_providers.dart';
import 'package:sqlacademy/features/progress/presentation/providers/progress_providers.dart';

class LessonsPage extends ConsumerWidget {
  const LessonsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lessons = ref.watch(lessonsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('SQL Server Academy')),
      body: lessons.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Dersler yüklenemedi: $error')),
        data: (items) => _ChapterList(lessons: items),
      ),
    );
  }
}

class _ChapterList extends ConsumerWidget {
  const _ChapterList({required this.lessons});

  final List<Lesson> lessons;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressControllerProvider).value;

    final chapters = <String, List<Lesson>>{};
    for (final lesson in lessons) {
      chapters.putIfAbsent(lesson.chapter, () => []).add(lesson);
    }

    return ListView(
      children: [
        for (final entry in chapters.entries)
          ExpansionTile(
            title: Text(entry.key),
            subtitle: Text(
              '${entry.value.where((l) => progress?.isLessonCompleted(l.id) ?? false).length}'
              ' / ${entry.value.length} ders tamamlandı',
            ),
            children: [
              for (final lesson in entry.value)
                ListTile(
                  leading: Icon(
                    (progress?.isLessonCompleted(lesson.id) ?? false)
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                  ),
                  title: Text(lesson.title),
                  subtitle: Text(lesson.summary),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => LessonDetailPage(lesson: lesson),
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
