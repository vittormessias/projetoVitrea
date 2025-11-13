// lib/models/ranking_model.dart

import 'package:flutter/material.dart';
import 'recycler_model.dart'; // Importa o modelo de item

class RankingModel with ChangeNotifier {
  List<Recycler> recyclers = [];
  Recycler currentUserRank = Recycler(rank: -1, name: 'Você', kgRecycled: 0, points: 0, avatarUrl: '');

  bool isLoading = false;
  String errorMessage = '';

  // NOME CORRETO DA PROPRIEDADE
  void setRecyclers(List<Recycler> newRecyclers) {
    recyclers = newRecyclers;
    notifyListeners();
  }

  void setLoading(bool loading) {
    isLoading = loading;
    notifyListeners();
  }
}