class NewsItem {
  final String title;
  final String description;
  final DateTime publishedAt;
  final String source;

  NewsItem({
    required this.title,
    required this.description,
    required this.publishedAt,
    required this.source,
  });

  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(publishedAt);

    if (difference.inHours < 24) {
      return '${difference.inHours}h fa';
    } else {
      return '${difference.inDays}g fa';
    }
  }
}