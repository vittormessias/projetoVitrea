// lib/controllers/ranking_controller.dart

import 'package:flutter/material.dart';
import '../models/ranking_model.dart';
import '../models/recycler_model.dart';
import '../services/api_service.dart';

class RankingController with ChangeNotifier {
  final RankingModel model = RankingModel();
  final ApiService _apiService = ApiService();

  RankingController() {
    fetchRankingData();
  }

  Future<void> fetchRankingData() async {
    model.setLoading(true);
    model.errorMessage = '';

    try {
      final data = await _apiService.fetchRankingData();
      model.setRecyclers(data); // Usa o nome da função setRecyclers

      // Busca o usuário marcado com "(Você)"
      model.currentUserRank = data.firstWhere(
              (r) => r.name.contains('(Você)'),
          orElse: () => Recycler(rank: -1, name: 'Você', kgRecycled: 0, points: 0, avatarUrl: '')
      );

    } catch (e) {
      model.errorMessage = 'Falha ao carregar o ranking. Tente novamente.';
    } finally {
      model.setLoading(false);
    }
  }

  // 🚨 CORREÇÃO: Deve retornar Future<void>
  Future<void> refreshRanking() {
    // Retorna a promessa (Future) da função fetchRankingData
    return fetchRankingData();
  }
}