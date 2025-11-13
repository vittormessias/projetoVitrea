import 'package:flutter/material.dart';
import '../models/login_model.dart';
// Note: Você precisará definir o caminho para a Tela de Feed (Home) no seu main.dart

class LoginController with ChangeNotifier {
  final LoginModel _model = LoginModel();
  LoginModel get model => _model;

  // Atualiza o Model sempre que o campo de email muda
  void setEmail(String email) {
    _model.email = email.trim();
  }

  // Atualiza o Model sempre que o campo de senha muda
  void setSenha(String senha) {
    _model.senha = senha.trim();
  }

  // Lógica de Negócios: Simulação do Login
  Future<void> fazerLogin(BuildContext context) async {
    // 1. Validação básica (feita pelo Controller)
    if (_model.email.isEmpty || _model.senha.isEmpty) {
      _model.mensagemErro = 'Preencha o email e a senha.';
      notifyListeners();
      return;
    }

    _model.isLoading = true;
    _model.mensagemErro = '';
    notifyListeners(); // Notifica a View para mostrar o loader

    try {
      // 2. Simulação da chamada de API/Backend
      await Future.delayed(Duration(seconds: 2));

      // 3. Simulação de um login bem-sucedido
      if (_model.email == 'teste@vitrea.com' && _model.senha == '123456') {

        // **Sucesso:** O Controller navega para a próxima View
        // Note: Assumindo que '/feed' será sua rota para a tela principal
        Navigator.of(context).pushReplacementNamed('/perfil');

      } else {
        // Simulação de falha
        _model.mensagemErro = 'Email ou senha inválidos.';
      }
    } catch (e) {
      _model.mensagemErro = 'Erro de conexão. Tente mais tarde.';
    } finally {
      _model.isLoading = false;
      notifyListeners(); // Notifica a View para ocultar o loader
    }
  }

  // Ação para navegar para a tela de Cadastro
  void navegarParaCadastro(BuildContext context) {
    Navigator.of(context).pushNamed('/cadastro');
  }
}