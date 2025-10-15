class BlogPost {
  final String id;
  final String title;
  final String excerpt;
  final String assetPath; // e.g. assets/posts/001_...md
  final DateTime date;

  BlogPost({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.assetPath,
    required this.date,
  });
}
