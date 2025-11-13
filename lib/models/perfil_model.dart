// lib/models/perfil_model.dart

import 'package:flutter/material.dart';

class PerfilModel with ChangeNotifier {
  // Propriedades mínimas para inicialização
  String userName = 'Vítor Messias';
  String userEmail = 'm.vitormessias@gmail.com';
  bool isLoading = false;

  // Dados do perfil
  int pontos = 0;
  String nivel = "Iniciante";
  double kgReciclados = 0.0;
  int numReciclados = 0;
  String ranking = "#-";

  // Propriedades do Nível
  String userLevel = 'Iniciante';
  int pointsToNextLevel = 100;

  PerfilModel();
}