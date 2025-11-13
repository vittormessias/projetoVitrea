class Recycler {
  final String name;
  final double kgRecycled;
  final int rank;
  final int points; // Campo necessário para a correção do PerfilView
  final String avatarUrl; // Campo necessário para a correção do PerfilView

  Recycler({
    required this.name,
    required this.kgRecycled,
    required this.rank,
    required this.points,
    required this.avatarUrl,
  });

  // Método de conveniência para criar um Recycler a partir de um mapa (Firestore)
  factory Recycler.fromMap(Map<String, dynamic> data) {
    return Recycler(
      name: data['name'] ?? 'Usuário Desconhecido',
      kgRecycled: (data['kgRecycled'] as num?)?.toDouble() ?? 0.0,
      rank: data['rank'] ?? 0,
      points: data['points'] ?? 0,
      avatarUrl: data['avatarUrl'] ?? '',
    );
  }
}