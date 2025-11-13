// lib/controllers/feed_controller.dart

import 'package:flutter/material.dart';
import '../models/feed_model.dart';

class FeedController with ChangeNotifier {
  final FeedModel _model = FeedModel();
  FeedModel get model => _model;

  // Carrega dados simulados ao iniciar o Controller
  FeedController() {
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    _model.isLoading = true;
    notifyListeners();

    // Simulação de carregamento de dados do backend
    await Future.delayed(Duration(milliseconds: 800));

    _model.userName = "Vitor";
    _model.currentPoints = 55;
    _model.kgVidroReciclado = 12.5;
    _model.kgCo2Economizado = 5.3;
    _model.energiaEconomizadaKwh = 8.1;
    _model.equivalenteEmArvores = 4;
    _model.reciclagemFeitas = 7;
    _model.impactoGlobalVidroKg = 1500.0;
    _model.impactoGlobalCo2Kg = 600.0;

    _model.isLoading = false;
    notifyListeners();
  }

  void navegarParaReciclagem(BuildContext context) {
    // Navega para a tela 'Adicionar' (índice 1 da Navbar)
    print("Navegar para a tela de Adicionar Reciclagem");
    // Você implementará a rota '/adicionar' e o Controller correspondente depois.
    // Exemplo: Navigator.of(context).pushReplacementNamed('/adicionar');
  }
}