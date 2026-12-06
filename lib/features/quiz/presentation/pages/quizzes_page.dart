import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/progress/presentation/providers/progress_providers.dart';
import 'package:sqlacademy/features/quiz/presentation/pages/quiz_page.dart';
import 'package:sqlacademy/features/quiz/presentation/providers/quiz_providers.dart';

class QuizzesPage extends ConsumerWidget {
  const QuizzesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizzes = ref.watch(quizzesProvider);
    final progress = ref.watch(progressControllerProvider).value;

    return Scaffold(
      appBar: AppBar(title: const Text('Quizler')),
      body: quizzes.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Quizler yüklenemedi: $error')),
        data: (items) => ListView.separated(
          itemCount: items.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final quiz = items[index];
            final best = progress?.bestScoreFor(quiz.id);
            return ListTile(
              leading: const Icon(Icons.quiz_outlined),
              title: Text(quiz.title),
              subtitle: Text('${quiz.questions.length} soru'),
              trailing: best == null
                  ? const Icon(Icons.chevron_right)
                  : Chip(label: Text('En iyi: %$best')),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => QuizPage(quiz: quiz),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
