class Comment {
  const Comment({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.author,
  });

  final String id;
  final String text;
  final DateTime createdAt;
  final String author;
}
