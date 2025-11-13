// lib/models/feed_model.dart

class FeedModel {
  // Dados principais
  String userName = "Vitor";
  String userLevel = "Iniciante";
  int currentPoints = 0;
  int pointsToNextLevel = 100;

  // Estatísticas principais
  double kgVidroReciclado = 0.0;
  double kgCo2Economizado = 0.0;

  // Impacto Ambiental
  double energiaEconomizadaKwh = 0.0;
  int equivalenteEmArvores = 0;
  int reciclagemFeitas = 0;

  // Impacto Global
  double impactoGlobalVidroKg = 0.0;
  double impactoGlobalCo2Kg = 0.0;

  bool isLoading = false;
  String errorMessage = '';
}