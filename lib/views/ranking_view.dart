// lib/views/ranking_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:glass/glass.dart';

import '../models/recycler_model.dart';
import '../controllers/ranking_controller.dart';
import '../models/ranking_model.dart';


class RankingView extends StatefulWidget {
  @override
  _RankingViewState createState() => _RankingViewState();
}

class _RankingViewState extends State<RankingView> {
  int _selectedIndex = 3;
  final Color primaryColor = Color(0xFF18A558); // Verde principal
  final Color secondaryColor = Color(0xFFC700FF); // Roxo/Cores de destaque

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Usar o método existente no RankingController
      Provider.of<RankingController>(context, listen: false).refreshRanking();
    });
  }

  // --- Função de Navegação da Navbar ---
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    String? routeName;
    if (index == 0) routeName = '/feed';
    else if (index == 1) routeName = '/adicionar';
    else if (index == 2) routeName = '/localizacao';
    else if (index == 4) routeName = '/perfil';

    if (routeName != null) {
      Navigator.of(context).pushReplacementNamed(routeName);
    }
  }
  // ------------------------------------

  @override
  Widget build(BuildContext context) {
    return Consumer<RankingController>(
      builder: (context, controller, child) {
        final model = controller.model;
        final currentUser = model.currentUserRank;

        return Scaffold(
          backgroundColor: Colors.grey.shade50,
          body: Stack(
            children: [
              // Área de Fundo com Gradiente (Topo)
              Container(
                height: 250,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [secondaryColor, primaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),

              SafeArea(
                child: RefreshIndicator( // Permite o "puxar para atualizar"
                  // CORREÇÃO: Chamando o método refreshRanking dentro de uma função anônima
                  onRefresh: () => controller.refreshRanking(),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Cabeçalho da Tela
                        Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.emoji_events, color: Colors.white, size: 36),
                                  SizedBox(width: 10),
                                  Text('Ranking', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              Text('Veja os maiores recicladores', style: TextStyle(color: Colors.white70, fontSize: 16)),
                            ],
                          ),
                        ),

                        // Cartão de Classificação Geral (Glassmorphism)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: _buildRankingHeaderCard(currentUser),
                        ),

                        // Lista do Ranking
                        model.isLoading
                            ? Padding(
                          padding: const EdgeInsets.only(top: 50.0),
                          child: Center(child: CircularProgressIndicator(color: primaryColor)),
                        )
                            : Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: model.recyclers.length,
                            itemBuilder: (context, index) {
                              return _buildRankingItem(model.recyclers[index], primaryColor);
                            },
                          ),
                        ),

                        SizedBox(height: 80),
                      ],
                    ),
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
            onTap: _onItemTapped,
          ),
        );
      },
    );
  }

  Widget _buildRankingHeaderCard(Recycler? currentUser) {
    String rank = currentUser?.rank != -1 ? '#${currentUser!.rank}' : '# -';
    String kg = currentUser?.kgRecycled.toStringAsFixed(1) ?? '0.0';
    String points = currentUser?.points.toString() ?? '0';

    Widget content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Classificação Geral',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatDetail(Icons.military_tech, 'Sua Posição', rank, secondaryColor),
              _buildStatDetail(Icons.eco, 'Total Reciclado', '$kg kg', primaryColor),
              _buildStatDetail(Icons.star, 'Pontos', points, Colors.amber),
            ],
          ),
        ],
      ),
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white.withOpacity(0.4),
        border: Border.all(color: Colors.white38),
      ),
      child: content,
    ).asGlass(
      clipBorderRadius: BorderRadius.circular(15),
      tintColor: Colors.white.withOpacity(0.1),
      blurX: 5,
      blurY: 5,
    );
  }

  Widget _buildStatDetail(IconData icon, String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 24),
        SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.white70)),
      ],
    );
  }

  Widget _buildRankingItem(Recycler recycler, Color primaryColor) {
    bool isUser = recycler.name.contains('(Você)');
    String displayName = recycler.name.replaceAll(' (Você)', '');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isUser ? primaryColor.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: isUser ? Border.all(color: primaryColor, width: 1.5) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                _buildRankIcon(recycler.rank, primaryColor),
                SizedBox(width: 15),
                // Nome
                Text(
                  displayName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isUser ? FontWeight.bold : FontWeight.w500,
                    color: isUser ? primaryColor : Colors.black87,
                  ),
                ),
              ],
            ),

            // Coluna de Dados (KG e Pontos)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${recycler.kgRecycled.toStringAsFixed(1)} kg',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                Text(
                  '${recycler.points} pts', // Exibindo pontos
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRankIcon(int rank, Color primaryColor) {
    if (rank <= 3) {
      Color color;
      if (rank == 1) color = Colors.amber.shade700;
      else if (rank == 2) color = Colors.grey.shade400;
      else color = Colors.brown.shade400;

      return Icon(Icons.emoji_events, color: color, size: 30);
    }

    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        '#$rank',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey.shade700),
      ),
    );
  }
}