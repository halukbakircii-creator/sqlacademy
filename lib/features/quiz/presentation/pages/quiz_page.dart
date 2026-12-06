import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlacademy/features/progress/presentation/providers/progress_providers.dart';
import 'package:sqlacademy/features/quiz/domain/entities/quiz.dart';
import 'package:sqlacademy/features/quiz/domain/usecases/calculate_quiz_score.dart';
import 'package:sqlacademy/features/quiz/presentation/providers/quiz_providers.dart';

class QuizPage extends ConsumerStatefulWidget {
  const QuizPage({required this.quiz, super.key});

  final Quiz quiz;

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
  int _index = 0;
  int? _selected;
  final List<int?> _answers = [];
  QuizScore? _score;

  @override
  Widget build(BuildContext context) {
    final score = _score;

    return Scaffold(
      appBar: AppBar(title: Text(widget.quiz.title)),
      body: score == null
          ? _buildQuestion(context)
          : _buildResult(context, score),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final quiz = widget.quiz;
    final question = quiz.questions[_index];
    final colors = Theme.of(context).colorScheme;
    final selected = _selected;
    final isLast = _index == quiz.questions.length - 1;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        LinearProgressIndicator(value: (_index + 1) / quiz.questions.length),
        const SizedBox(height: 8),
        Text('Soru ${_index + 1} / ${quiz.questions.length}'),
        const SizedBox(height: 16),
        Text(question.text, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 16),
        for (var i = 0; i < question.options.length; i++)
          Card(
            color: _optionColor(colors, question, i),
            child: ListTile(
              title: Text(question.options[i]),
              trailing: _optionIcon(question, i),
              onTap: selected == null ? () => _select(i) : null,
            ),
          ),
        if (selected != null) ...[
          const SizedBox(height: 8),
          Text(question.explanation),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _next,
            child: Text(isLast ? 'Sonucu gör' : 'Sonraki soru'),
          ),
        ],
      ],
    );
  }

  Color? _optionColor(ColorScheme colors, QuizQuestion question, int index) {
    final selected = _selected;
    if (selected == null) return null;
    if (index == question.correctIndex) return colors.tertiaryContainer;
    if (index == selected) return colors.errorContainer;
    return null;
  }

  Widget? _optionIcon(QuizQuestion question, int index) {
    final selected = _selected;
    if (selected == null) return null;
    if (index == question.correctIndex) return const Icon(Icons.check_circle);
    if (index == selected) return const Icon(Icons.cancel);
    return null;
  }

  Widget _buildResult(BuildContext context, QuizScore score) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              score.percent >= 60 ? Icons.emoji_events : Icons.refresh,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text('%${score.percent}', style: textTheme.headlineLarge),
            const SizedBox(height: 8),
            Text('${score.correct} / ${score.total} doğru'),
            const SizedBox(height: 24),
            FilledButton(onPressed: _retry, child: const Text('Tekrar dene')),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Bitir'),
            ),
          ],
        ),
      ),
    );
  }

  void _select(int optionIndex) {
    setState(() {
      _selected = optionIndex;
      _answers.add(optionIndex);
    });
  }

  void _next() {
    final isLast = _index == widget.quiz.questions.length - 1;
    if (isLast) {
      _finish();
    } else {
      setState(() {
        _index++;
        _selected = null;
      });
    }
  }

  Future<void> _finish() async {
    final score =
        ref.read(calculateQuizScoreProvider).call(widget.quiz, _answers);
    setState(() => _score = score);
    await ref
        .read(progressControllerProvider.notifier)
        .recordQuizScore(widget.quiz.id, score.percent);
  }

  void _retry() {
    setState(() {
      _index = 0;
      _selected = null;
      _answers.clear();
      _score = null;
    });
  }
}
