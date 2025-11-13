// lib/models/localizacao_model.dart

import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart'; // Importado para usar Marker

class LocalizacaoModel {
  // Posição inicial da câmera (São Paulo - Ponto de partida)
  LatLng initialCameraPosition = LatLng(-23.550520, -46.633308);

  // Localização atual do usuário
  LatLng? userLocation;

  // Lista de marcadores no mapa (pontos de coleta e usuário)
  List<Marker> markers = [];

  // Estado de carregamento
  bool isLoading = true;
  String errorMessage = '';
}