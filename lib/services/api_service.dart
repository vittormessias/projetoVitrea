// lib/services/api_service.dart

import '../models/feed_item_model.dart';
import '../models/recycler_model.dart'; // Import necessário

class ApiService {

  // --- FUNÇÕES DO FEED ---
  Future<List<FeedItem>> fetchFeedData() async {
    await Future.delayed(Duration(milliseconds: 500));

    // Dados Mockados para o Feed
    return [
      FeedItem(
        id: '1',
        title: 'Nova Parceria em SP!',
        description: 'Encontramos 5 novos pontos de coleta na região central. Confira no mapa!',
        imageUrl: 'url_da_imagem_noticia_1',
        type: 'Notícia',
        date: DateTime.now().subtract(Duration(hours: 2)),
      ),
      // ...
    ];
  }

  // --- FUNÇÕES DE RANKING ---
  Future<List<Recycler>> fetchRankingData() async {
    await Future.delayed(Duration(milliseconds: 700));

    // Dados Mockados para o Ranking
    return [
      Recycler(rank: 1, name: 'EcoHero (Você)', kgRecycled: 550.0, points: 5500, avatarUrl: 'url_avatar_1'),
      Recycler(rank: 2, name: 'VidroZero', kgRecycled: 420.5, points: 4205, avatarUrl: 'url_avatar_2'),
      // ...
    ];
  }

  // --- FUNÇÕES DE ADIÇÃO (REGISTRO) ---
  Future<bool> registerRecycling({
    required double kgVidro,
    required String tipoVidro,
  }) async {
    await Future.delayed(Duration(seconds: 2));

    if (kgVidro > 0) {
      print('Reciclagem registrada: $kgVidro kg de $tipoVidro');
      return true; // Sucesso
    } else {
      return false; // Falha
    }
  }
}