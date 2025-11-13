// lib/views/feed_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:glass/glass.dart';
import '../controllers/feed_controller.dart';
import '../models/feed_model.dart';

class FeedView extends StatefulWidget {
  @override
  _FeedViewState createState() => _FeedViewState();
}

class _FeedViewState extends State<FeedView> {
  // Índice selecionado: Início é o 1º item (índice 0)
  int _selectedIndex = 0;
  final Color primaryColor = Color(0xFF18A558);

  // --- Função de Navegação da Navbar ---
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    String? routeName;
    if (index == 2) {
      routeName = '/localizacao'; // Mapa
    } else if (index == 4) {
      routeName = '/perfil'; // Perfil
    }
    // O índice 0 (Início) já é a tela atual, não faz nada.

    if (routeName != null) {
      Navigator.of(context).pushReplacementNamed(routeName);
    }
  }
  // ------------------------------------

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<FeedController>(context);
    final model = controller.model;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(color: primaryColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.recycling, color: primaryColor, size: 22),
            ),
            SizedBox(width: 8),
            Text('Vítrea', style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor, fontSize: 20)),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: model.isLoading
          ? Center(child: CircularProgressIndicator(color: primaryColor))
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Olá, ${model.userName}! 👋', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),

            _buildLevelCard(model, primaryColor),
            SizedBox(height: 16),

            Row(
              children: [
                Expanded(child: _buildMainStatCard(
                    Icons.eco, '${model.kgVidroReciclado} kg', 'Vidro Reciclado', primaryColor)),
                SizedBox(width: 16),
                Expanded(child: _buildMainStatCard(
                    Icons.cloud, '${model.kgCo2Economizado} kg', 'CO₂ Economizado', primaryColor)),
              ],
            ),
            SizedBox(height: 32),

            Text('Seu Impacto Ambiental', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Total alcançado por você', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
            SizedBox(height: 8),

            _buildImpactCard(model, primaryColor),
            SizedBox(height: 32),

            Text('Impacto Global', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Toda a comunidade', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
            SizedBox(height: 8),

            _buildGlobalImpactCard(model, primaryColor),
            SizedBox(height: 32),

            _buildCallToActionCard(controller, primaryColor),
            SizedBox(height: 16),
          ],
        ),
      ),
      // --- Barra de Navegação Inferior ---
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
        onTap: _onItemTapped,
      ),
    );
  }

  // Widget: Cartão de Nível
  Widget _buildLevelCard(FeedModel model, Color primaryColor) {
    return Card(
      color: primaryColor.withOpacity(0.1),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.star_border, color: primaryColor, size: 28),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(model.userLevel, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('${model.currentPoints} pontos', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ],
                ),
                Text('${model.pointsToNextLevel - model.currentPoints} pts para próximo nível', style: TextStyle(color: Colors.grey.shade600)),
              ],
            ),
            SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: model.currentPoints / model.pointsToNextLevel,
                backgroundColor: Colors.grey.shade300,
                color: primaryColor,
                minHeight: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget: Cards de Estatísticas Principais (Vidro / CO2)
  Widget _buildMainStatCard(IconData icon, String value, String subtitle, Color primaryColor) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: primaryColor, size: 30),
            SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // Widget: Card de Impacto (Glassmorphism) - CORRIGIDO
  Widget _buildImpactCard(FeedModel model, Color primaryColor) {
    Widget cardContent = Column(
      children: [
        _buildImpactItem(Icons.flash_on, 'Energia Economizada', '${model.energiaEconomizadaKwh} kWh', primaryColor),
        Divider(color: Colors.white24, height: 1),
        _buildImpactItem(Icons.forest, 'Equivalente em Árvores', '${model.equivalenteEmArvores} árvores', primaryColor),
        Divider(color: Colors.white24, height: 1),
        _buildImpactItem(Icons.bookmark_border, 'Reciclagens Feitas', '${model.reciclagemFeitas} vezes', primaryColor),
      ],
    );

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white.withOpacity(0.5),
      ),
      child: cardContent,
    ).asGlass(
      clipBorderRadius: BorderRadius.circular(15),
      tintColor: primaryColor.withOpacity(0.1),
      blurX: 5,
      blurY: 5,
    );
  }

  // Widget: Item dentro do Cartão de Impacto
  Widget _buildImpactItem(IconData icon, String title, String value, Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 28),
          SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
              Text(value, style: TextStyle(fontSize: 14, color: primaryColor)),
            ],
          ),
        ],
      ),
    );
  }

  // Widget: Cartão de Impacto Global
  Widget _buildGlobalImpactCard(FeedModel model, Color primaryColor) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.public, color: primaryColor, size: 28),
                SizedBox(width: 10),
                Text('Impacto Global', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text('${model.impactoGlobalVidroKg} kg', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryColor)),
                    Text('Vidro total', style: TextStyle(color: Colors.grey)),
                  ],
                ),
                SizedBox(width: 20),
                Column(
                  children: [
                    Text('${model.impactoGlobalCo2Kg} kg', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryColor)),
                    Text('CO₂ Evitado', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget: Call to Action (Comece a Reciclar!)
  Widget _buildCallToActionCard(FeedController controller, Color primaryColor) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () => controller.navegarParaReciclagem(context),
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Comece a Reciclar!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor),
              ),
              SizedBox(width: 10),
              Icon(Icons.chevron_right, color: primaryColor),
            ],
          ),
        ),
      ),
    );
  }
}