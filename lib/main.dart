import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Imports de Views e Controllers
import 'controllers/perfil_controller.dart';
import 'views/perfil_view.dart';
import 'controllers/login_controller.dart';
import 'views/login_view.dart';
import 'controllers/localizacao_controller.dart';
import 'views/localizacao_view.dart';
import 'controllers/feed_controller.dart';
import 'views/feed_view.dart'; // Importado
import 'controllers/adicionar_controller.dart';
import 'views/adicionar_view.dart';
import 'controllers/ranking_controller.dart';
import 'views/ranking_view.dart';
import 'controllers/conversas_controller.dart';
import 'views/conversas_view.dart';
import 'views/favoritos_view.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        // Injeção de todos os Controllers
        ChangeNotifierProvider(create: (_) => LoginController()),
        ChangeNotifierProvider(create: (_) => PerfilController()),
        ChangeNotifierProvider(create: (_) => LocalizacaoController()),
        ChangeNotifierProvider(create: (_) => FeedController()), // Injetado
        ChangeNotifierProvider(create: (_) => AdicionarController()),
        ChangeNotifierProvider(create: (_) => RankingController()),
        ChangeNotifierProvider(create: (_) => ConversasController()),
      ],
      child: MeuAplicativo(),
    ),
  );
}

class MeuAplicativo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vítrea App',
      theme: ThemeData(
        primarySwatch: MaterialColor(0xFF18A558, <int, Color>{
          50: Color(0xFFE4F0E9), 100: Color(0xFFBCE1CD), 200: Color(0xFF90D0AE),
          300: Color(0xFF63BD8E), 400: Color(0xFF3FAD77), 500: Color(0xFF18A558),
          600: Color(0xFF159950), 700: Color(0xFF118B46), 800: Color(0xFF0C7D3D),
          900: Color(0xFF06612C),
        }),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Montserrat',
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        // Mapeamento de todas as rotas
        '/login': (context) => LoginView(),
        '/feed': (context) => FeedView(), // Mapeado corretamente!
        '/perfil': (context) => PerfilView(),
        '/localizacao': (context) => LocalizacaoView(),
        '/adicionar': (context) => AdicionarView(),
        '/ranking': (context) => RankingView(),
        '/conversas': (context) => ConversasView(),
        '/favoritos': (context) => FavoritosView(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}