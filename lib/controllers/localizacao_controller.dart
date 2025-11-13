// lib/controllers/localizacao_controller.dart

import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/flutter_map.dart';
import '../models/localizacao_model.dart';

class LocalizacaoController with ChangeNotifier {
  final LocalizacaoModel _model = LocalizacaoModel();
  LocalizacaoModel get model => _model;

  Location location = Location();
  MapController mapController = MapController();

  // Função para centralizar o mapa (usada pelo botão flutuante)
  void centralizarMapa() {
    if (_model.userLocation != null) {
      mapController.move(_model.userLocation!, 15); // Move e aplica zoom 15
    }
  }

  // --- Função principal para obter a localização ---
  Future<void> getUserLocation() async {
    _model.isLoading = true;
    _model.errorMessage = '';
    notifyListeners();

    try {
      // 1. Verificar e solicitar permissão de serviço (GPS ligado)
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) {
          _model.errorMessage = "Serviço de localização desativado.";
          return;
        }
      }

      // 2. Verificar e solicitar permissão de acesso
      PermissionStatus permissionGranted = await location.hasPermission();
      if (permissionGranted == PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
        if (permissionGranted != PermissionStatus.granted) {
          _model.errorMessage = "Permissão de localização negada.";
          return;
        }
      }

      // 3. Obter a localização
      LocationData locationData = await location.getLocation();
      LatLng userPos = LatLng(locationData.latitude!, locationData.longitude!);

      _model.userLocation = userPos;

      // Limpar marcadores e adicionar o novo marcador de usuário
      _model.markers.clear();
      _model.markers.add(
        Marker(
          width: 60.0,
          height: 60.0,
          point: userPos,
          child: Icon(Icons.my_location, color: Colors.blue.shade800, size: 35),
        ),
      );

      // Simular a adição de pontos de coleta próximos
      _addCollectionPoints(userPos);

      // Centralizar o mapa na localização do usuário
      mapController.move(userPos, 15);

    } catch (e) {
      _model.errorMessage = "Erro ao obter localização: ${e.toString()}";
    } finally {
      _model.isLoading = false;
      notifyListeners();
    }
  }

  // Simula a adição de pontos de coleta próximos
  void _addCollectionPoints(LatLng userPos) {
    // Adicionar marcadores próximos ao usuário (exemplo)
    final Color greenColor = Color(0xFF18A558);

    // Ponto 1 (um pouco ao norte e oeste)
    _model.markers.add(
      Marker(
        width: 60.0,
        height: 60.0,
        point: LatLng(userPos.latitude + 0.005, userPos.longitude - 0.002),
        child: Icon(Icons.recycling, color: greenColor, size: 35),
      ),
    );
    // Ponto 2 (um pouco ao sul e leste)
    _model.markers.add(
      Marker(
        width: 60.0,
        height: 60.0,
        point: LatLng(userPos.latitude - 0.003, userPos.longitude + 0.004),
        child: Icon(Icons.recycling, color: greenColor, size: 35),
      ),
    );
  }
}