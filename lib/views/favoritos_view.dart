// lib/views/favoritos_view.dart

import 'package:flutter/material.dart';
import 'package:glass/glass.dart';

class FavoritosView extends StatelessWidget {
  final Color primaryColor = Color(0xFFE91E63);
  final Color secondaryColor = Color(0xFFC700FF);
  final Color buttonColor = Color(0xFFE91E63);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
          // 1. Fundo com Gradiente (Topo)
          Container(
            height: 200,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [secondaryColor, primaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(top: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Cabeçalho (Meus Favoritos)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(Icons.arrow_back, color: Colors.white),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            SizedBox(width: 5),
                            Icon(Icons.favorite, color: Colors.white, size: 30),
                            SizedBox(width: 10),
                            Text(
                              'Meus Favoritos',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 45.0),
                          child: Text(
                            '0 estabelecimentos',
                            style: TextStyle(color: Colors.white70, fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),

                  // 3. Cartão Central de Conteúdo (Glassmorphism)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: _buildEmptyStateCard(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildEmptyStateCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30),
      constraints: BoxConstraints(minHeight: 250),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white38),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 70, color: Colors.grey.shade400),
          SizedBox(height: 15),
          Text(
            'Nenhum favorito ainda',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 5),
          Text(
            'Favorite estabelecimentos para acessá-los rapidamente',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 25),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushReplacementNamed('/localizacao');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: Text(
              'Explorar Pontos de Coleta',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    ).asGlass(
      clipBorderRadius: BorderRadius.circular(20),
      tintColor: Colors.white.withOpacity(0.1),
      blurX: 5,
      blurY: 5,
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    int currentIndex = 4;
    final Color navColor = Color(0xFF18A558);

    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
        BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Adicionar'),
        BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Mapa'),
        BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'Ranking'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
      ],
      currentIndex: currentIndex,
      selectedItemColor: navColor,
      unselectedItemColor: Colors.grey.shade600,
      showUnselectedLabels: true,
      onTap: (index) {
        if (index != currentIndex) {
          String? routeName;
          if (index == 0) routeName = '/feed';
          else if (index == 1) routeName = '/adicionar';
          else if (index == 2) routeName = '/localizacao';
          else if (index == 3) routeName = '/ranking';
          else if (index == 4) routeName = '/perfil';

          if (routeName != null) {
            Navigator.of(context).pushReplacementNamed(routeName);
          }
        }
      },
    );
  }
}