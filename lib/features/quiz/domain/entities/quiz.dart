/// Bir bölüme ait çoktan seçmeli sınav.
class Quiz {
  const Quiz({
    required this.id,
    required this.title,
    required this.chapter,
    required this.questions,
  });

  final String id;
  final String title;
  final String chapter;
  final List<QuizQuestion> questions;
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String text;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
