// lib/controllers/perfil_controller.dart

import 'package:flutter/material.dart';
import '../models/perfil_model.dart'; // Import corrigido

class PerfilController with ChangeNotifier {
  final PerfilModel _model = PerfilModel();

  PerfilModel get model => _model;

  PerfilController() {
    carregarPerfil();
  }

  Future<void> carregarPerfil() async {
    _model.isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 1));

    // Dados que seriam preenchidos pela API
    _model.pontos = 150;
    _model.nivel = "Básico";
    _model.kgReciclados = 12.5;
    _model.numReciclados = 8;
    _model.ranking = "#102";

    _model.isLoading = false;
    notifyListeners();
  }

  void sairDaConta(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil('/login', (Route<dynamic> route) => false);
  }

  void navegarParaChat(BuildContext context) {
    print("Navegar para a tela de Chat (Conversas)");
  }
}