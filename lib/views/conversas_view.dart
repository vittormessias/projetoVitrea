// lib/views/conversas_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/conversas_controller.dart';
import '../models/conversas_model.dart';
import 'package:glass/glass.dart';

class ConversasView extends StatefulWidget {
  @override
  _ConversasViewState createState() => _ConversasViewState();
}

class _ConversasViewState extends State<ConversasView> {
  final Color primaryColor = Color(0xFF18A558);
  final Color secondaryColor = Color(0xFF00BFFF);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ConversasController>(context, listen: false).carregarConversas();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ConversasController>(context);
    final model = controller.model;

    bool hasConversations = model.listaConversas.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
          // Área de Fundo com Gradiente (Topo)
          Container(
            height: 150,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [secondaryColor, primaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cabeçalho da Tela
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      SizedBox(width: 5),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Conversas', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                          Text('${model.listaConversas.length} conversas', style: TextStyle(color: Colors.white70, fontSize: 14)),
                        ],
                      ),
                    ],
                  ),
                ),

                // Conteúdo Principal
                Expanded(
                  child: model.isLoading
                      ? Center(child: CircularProgressIndicator(color: primaryColor))
                      : hasConversations
                      ? ListView.builder(
                    padding: EdgeInsets.only(top: 8),
                    itemCount: model.listaConversas.length,
                    itemBuilder: (context, index) {
                      final conversa = model.listaConversas[index];
                      return _buildConversaTile(conversa, controller);
                    },
                  )
                      : _buildEmptyConversationsPlaceholder(context),
                ),
              ],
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
        currentIndex: 4,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey.shade600,
        showUnselectedLabels: true,
        onTap: (index) {
          if (index == 0) Navigator.of(context).pushReplacementNamed('/feed');
          if (index == 1) Navigator.of(context).pushReplacementNamed('/adicionar');
          if (index == 2) Navigator.of(context).pushReplacementNamed('/localizacao');
          if (index == 3) Navigator.of(context).pushReplacementNamed('/ranking');
          if (index == 4) Navigator.of(context).pushReplacementNamed('/perfil');
        },
      ),
    );
  }

  Widget _buildEmptyConversationsPlaceholder(BuildContext context) {
    Widget content = Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.chat_bubble_outline, size: 60, color: Colors.grey.shade400),
            SizedBox(height: 15),
            Text(
              'Nenhuma conversa ainda',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            SizedBox(height: 8),
            Text(
              'Entre em contato com estabelecimentos para começar',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed('/localizacao');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text('Explorar Pontos de Coleta', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white.withOpacity(0.4),
          border: Border.all(color: Colors.white38),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: content,
      ).asGlass(
        clipBorderRadius: BorderRadius.circular(20),
        tintColor: Colors.white.withOpacity(0.1),
        blurX: 10,
        blurY: 10,
      ),
    );
  }

  Widget _buildConversaTile(Conversa conversa, ConversasController controller) {
    return InkWell(
      onTap: () {
        controller.carregarConversas(); // Ação simula a marcação como lida, atualizando o estado.
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Abrindo chat com ${conversa.interlocutor}'))
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade200, width: 1)),
          color: conversa.naoLida ? primaryColor.withOpacity(0.05) : Colors.white,
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: primaryColor.withOpacity(0.7),
              child: Text(conversa.interlocutor[0], style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    conversa.interlocutor,
                    style: TextStyle(
                      fontWeight: conversa.naoLida ? FontWeight.bold : FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    conversa.ultimaMensagem,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                      fontWeight: conversa.naoLida ? FontWeight.bold : FontWeight.normal,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  conversa.hora,
                  style: TextStyle(fontSize: 12, color: conversa.naoLida ? primaryColor : Colors.grey),
                ),
                if (conversa.naoLida)
                  Padding(
                    padding: const EdgeInsets.only(top: 5.0),
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}