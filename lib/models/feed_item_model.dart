// lib/models/feed_item_model.dart

class FeedItem {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String type; // Ex: 'Notícia', 'Reciclagem'
  final DateTime date;

  FeedItem({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.type,
    required this.date,
  });

  factory FeedItem.fromJson(Map<String, dynamic> json) {
    return FeedItem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String? ?? '',
      type: json['type'] as String? ?? 'Notícia',
      date: DateTime.parse(json['date'] as String),
    );
  }
}