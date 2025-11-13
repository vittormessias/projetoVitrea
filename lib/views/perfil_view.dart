import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:glass/glass.dart';
import '../controllers/perfil_controller.dart';
import '../controllers/ranking_controller.dart';
import '../models/ranking_model.dart';
// >>> CORREÇÃO 1: Adicionar o import para a classe Recycler
import '../models/recycler_model.dart';


class PerfilView extends StatefulWidget {
  @override
  _PerfilViewState createState() => _PerfilViewState();
}

class _PerfilViewState extends State<PerfilView> {
  int _selectedIndex = 4;
  final Color primaryColor = Color(0xFF18A558);

  void _onItemTapped(int index, BuildContext context) {
    setState(() {
      _selectedIndex = index;
    });

    String? routeName;
    if (index == 0) {
      routeName = '/feed';
    } else if (index == 1) {
      routeName = '/adicionar';
    } else if (index == 2) {
      routeName = '/localizacao';
    } else if (index == 3) {
      routeName = '/ranking';
    } else if (index == 4) {
      return;
    }

    if (routeName != null) {
      Navigator.of(context).pushReplacementNamed(routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    // OBTENÇÃO DOS CONTROLLERS (Apenas para demonstração, assumindo que existem)
    final perfilController = Provider.of<PerfilController>(context);
    // Assumindo um RankingController para buscar dados do ranking
    final rankingController = Provider.of<RankingController>(context);

    final model = perfilController.model;

    // Integração dos dados do Ranking (Simulação)
    String userRank = '# -';
    String userKg = '0.0';

    try {
      // CORREÇÃO: Usa 'recyclers' ao invés de 'topRecyclers'
      if (rankingController.model.recyclers.isNotEmpty) {
        final rankingData = rankingController.model.recyclers.firstWhere(
                (r) => r.name.contains('Você'),
            // CORREÇÃO 2: Adicionar os parâmetros points e avatarUrl
            orElse: () => Recycler(name: 'Você', kgRecycled: 0.0, rank: -1, points: 0, avatarUrl: '')
        );

        // CORREÇÃO: Usa 'recyclers' ao invés de 'topRecyclers'
        final userRankIndex = rankingController.model.recyclers.indexWhere((r) => r.name.contains('Você'));

        userRank = userRankIndex != -1 ? '#${userRankIndex + 1}' : '# -';
        userKg = rankingData.kgRecycled.toStringAsFixed(1);
      }
    } catch (e) {
      // Ignorar erros de busca se os modelos não estiverem completos
    }


    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
          // Fundo Verde (Topo)
          Container(
            height: 250,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF00C9FF), primaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(top: 20, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cabeçalho
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Meu Perfil', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                        Text('Suas informações e estatísticas', style: TextStyle(color: Colors.white70, fontSize: 16)),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  // Cartão Principal do Perfil
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: _buildProfileCard(model, userRank, userKg),
                  ),

                  SizedBox(height: 30),

                  // Opções de Menu
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        _buildProfileOption(context, perfilController,
                          icon: Icons.star_outline,
                          title: 'Meus Favoritos',
                          onTap: () {
                            // NAVEGAÇÃO CORRETA PARA FAVORITOS
                            Navigator.of(context).pushNamed('/favoritos');
                          },
                        ),
                        SizedBox(height: 10),
                        _buildProfileOption(context, perfilController,
                          icon: Icons.mail_outline,
                          title: 'Minhas Conversas',
                          onTap: () {
                            // NAVEGAÇÃO CORRETA PARA CONVERSAS
                            Navigator.of(context).pushNamed('/conversas');
                          },
                        ),
                        Divider(height: 1, color: Colors.grey.shade300),
                        SizedBox(height: 10),
                        _buildProfileOption(context, perfilController,
                          icon: Icons.logout,
                          title: 'Sair da Conta',
                          onTap: () => perfilController.sairDaConta(context),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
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
        onTap: (index) => _onItemTapped(index, context),
      ),
    );
  }

  // ASSINATURA CORRIGIDA DO CARTÃO (usa userName e userEmail do Model)
  Widget _buildProfileCard(dynamic model, String userRank, String userKg) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white38),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        children: [
          // Info Básica
          Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: primaryColor,
                child: Text(model.userName[0], style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              ),
              SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(model.userName, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text(model.userEmail, style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),

          // Nível e Pontos
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.star, color: primaryColor, size: 20),
                  SizedBox(width: 5),
                  Text('Nível Atual', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                ],
              ),
              Text(model.nivel, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: primaryColor)),
              Text('${model.pontos} pontos', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          Divider(height: 30, color: Colors.grey.shade300),

          // Estatísticas
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(Icons.how_to_reg, userRank, 'Ranking', Color(0xFFC700FF)),
              _buildStatItem(Icons.eco_outlined, userKg, 'kg reciclados', primaryColor),
              _buildStatItem(Icons.calendar_today_outlined, '0', 'reciclagens', Colors.blue.shade400),
            ],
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

  Widget _buildStatItem(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        SizedBox(height: 5),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
      ],
    );
  }

  Widget _buildProfileOption(BuildContext context, PerfilController controller, {required IconData icon, required String title, VoidCallback? onTap}) {
    Color iconColor = title == 'Sair da Conta' ? Colors.red.shade600 : primaryColor;

    VoidCallback? action = onTap;

    if (title == 'Sair da Conta') {
      action = () => controller.sairDaConta(context);
    }

    return GestureDetector(
      onTap: action,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: iconColor),
            SizedBox(width: 15),
            Expanded(
              child: Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: title == 'Sair da Conta' ? Colors.red.shade600 : Colors.black87)),
            ),
            if (title != 'Sair da Conta')
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}