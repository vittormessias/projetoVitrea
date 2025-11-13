// lib/controllers/conversas_controller.dart

import 'package:flutter/material.dart';
import '../models/conversas_model.dart';

class ConversasController with ChangeNotifier {
  final ConversasModel _model = ConversasModel();
  ConversasModel get model => _model;

  Future<void> carregarConversas() async {
    _model.isLoading = true;
    notifyListeners();

    // Simulação de chamada de API
    await Future.delayed(Duration(seconds: 1));

    _model.isLoading = false;
    notifyListeners();
  }

  void marcarComoLida(int index) {
    // Lógica para marcar como lida
    notifyListeners();
  }
}