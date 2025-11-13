// lib/views/localizacao_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../controllers/localizacao_controller.dart';
import '../models/localizacao_model.dart';

class LocalizacaoView extends StatefulWidget {
  @override
  _LocalizacaoViewState createState() => _LocalizacaoViewState();
}

class _LocalizacaoViewState extends State<LocalizacaoView> {
  int _selectedIndex = 2;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<LocalizacaoController>(context, listen: false).getUserLocation();
    });
  }

  void _onItemTapped(int index, BuildContext context) {
    setState(() {
      _selectedIndex = index;
    });

    String? routeName;
    if (index == 0) {
      routeName = '/feed'; // Início
    } else if (index == 1) {
      routeName = '/adicionar'; // Adicionar
    } else if (index == 3) { //
      routeName = '/ranking';
    } else if (index == 4) {
      routeName = '/perfil'; // Perfil
    }

    if (routeName != null) {
      Navigator.of(context).pushReplacementNamed(routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<LocalizacaoController>(context);
    final model = controller.model;
    final Color primaryColor = Color(0xFF18A558);

    // Deve vir do model.initialCameraPosition (verifique a importação do model)
    final LatLng initialCenter = model.userLocation ?? LatLng(-23.550520, -46.633309); // Valor fallback

    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: controller.mapController,
            options: MapOptions(
              initialCenter: initialCenter,
              initialZoom: 12,
              minZoom: 5,
              maxZoom: 18,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.vitrea_app_final',
              ),
              MarkerLayer(
                markers: model.markers,
              ),
            ],
          ),

          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(top: 40, bottom: 16, left: 24, right: 24),
              decoration: BoxDecoration(
                color: primaryColor,
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
              ),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pontos de Coleta', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text('Encontre o ponto mais próximo', style: TextStyle(fontSize: 16, color: Colors.white70)),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 80,
            left: 20,
            right: 20,
            child: ElevatedButton.icon(
              onPressed: model.isLoading ? null : controller.getUserLocation,
              icon: model.isLoading
                  ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : Icon(Icons.send_outlined, size: 24),
              label: Text('Minha Localização', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                elevation: 8,
              ),
            ),
          ),

          if (model.isLoading)
            Center(
              child: CircularProgressIndicator(color: primaryColor),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Adicionar'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Mapa'),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'Ranking'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey.shade600,
        showUnselectedLabels: true,
        onTap: (index) => _onItemTapped(index, context),
      ),
    );
  }
}