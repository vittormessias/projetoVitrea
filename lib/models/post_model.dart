class PostModel {
  final String user;
  final String caption;
  final double kgRecycled;
  final String imageUrl;

  PostModel({
    required this.user,
    required this.caption,
    required this.kgRecycled,
    required this.imageUrl,
  });

  // Método factory para criar um PostModel a partir de um JSON (simulação)
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      user: json['user'] ?? 'Anônimo',
      caption: json['caption'] ?? 'Nova reciclagem de vidro!',
      kgRecycled: (json['kgRecycled'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] ?? '',
    );
  }
}