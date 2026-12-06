import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/lessons/domain/entities/lesson.dart';
import 'package:sqlacademy/features/lessons/presentation/providers/lesson_providers.dart';
import 'package:sqlacademy/features/progress/domain/entities/progress.dart';
import 'package:sqlacademy/features/progress/presentation/providers/progress_providers.dart';
import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';
import 'package:sqlacademy/features/quiz/presentation/providers/quiz_providers.dart';

class ProgressPage extends ConsumerWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lessons = ref.watch(lessonsProvider).value;
    final quizzes = ref.watch(quizzesProvider).value ?? const <Quiz>[];
    final progress = ref.watch(progressControllerProvider).value;

    return Scaffold(
      appBar: AppBar(title: const Text('İlerleme')),
      body: (lessons == null || progress == null)
          ? const Center(child: CircularProgressIndicator())
          : _ProgressBody(
              lessons: lessons,
              quizzes: quizzes,
              progress: progress,
            ),
    );
  }
}

class _ProgressBody extends StatelessWidget {
  const _ProgressBody({
    required this.lessons,
    required this.quizzes,
    required this.progress,
  });

  final List<Lesson> lessons;
  final List<Quiz> quizzes;
  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final total = lessons.length;
    final done = lessons.where((l) => progress.isLessonCompleted(l.id)).length;
    final ratio = total == 0 ? 0.0 : done / total;

    final chapters = <String, List<Lesson>>{};
    for (final lesson in lessons) {
      chapters.putIfAbsent(lesson.chapter, () => []).add(lesson);
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Genel ilerleme', style: textTheme.titleMedium),
                const SizedBox(height: 12),
                LinearProgressIndicator(value: ratio),
                const SizedBox(height: 8),
                Text('$done / $total ders tamamlandı (%${(ratio * 100).round()})'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        for (final entry in chapters.entries)
          _ChapterProgressTile(
            chapter: entry.key,
            lessons: entry.value,
            quiz: quizzes.where((q) => q.chapter == entry.key).firstOrNull,
            progress: progress,
          ),
      ],
    );
  }
}

class _ChapterProgressTile extends StatelessWidget {
  const _ChapterProgressTile({
    required this.chapter,
    required this.lessons,
    required this.quiz,
    required this.progress,
  });

  final String chapter;
  final List<Lesson> lessons;
  final Quiz? quiz;
  final Progress progress;

  @override
  Widget build(BuildContext context) {
    final done = lessons.where((l) => progress.isLessonCompleted(l.id)).length;
    final bestScore = quiz == null ? null : progress.bestScoreFor(quiz!.id);

    return Card(
      child: ListTile(
        title: Text(chapter),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LinearProgressIndicator(value: done / lessons.length),
              const SizedBox(height: 4),
              Text('$done / ${lessons.length} ders'),
            ],
          ),
        ),
        trailing: Text(bestScore == null ? 'Quiz: —' : 'Quiz: %$bestScore'),
      ),
    );
  }
}
