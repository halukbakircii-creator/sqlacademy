/// Bir dersin içeriğini temsil eden domain varlığı.
class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.chapter,
    required this.order,
    required this.summary,
    required this.content,
    this.exampleQuery,
  });

  final String id;
  final String title;
  final String chapter;
  final int order;
  final String summary;
  final String content;
  final String? exampleQuery;
}
