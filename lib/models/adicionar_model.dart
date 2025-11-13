// lib/models/adicionar_model.dart

import 'package:flutter/material.dart';

class AdicionarModel with ChangeNotifier {
  // 1. ADICIONAR TEXTEDITINGCONTROLLERS
  final TextEditingController pesoController = TextEditingController();
  final TextEditingController localController = TextEditingController();
  final TextEditingController observacoesController = TextEditingController();

  // 2. ATUALIZAR NOMES DE ESTADO PARA CORRESPONDER À VIEW
  String? mensagemSucesso; // Nome usado na View
  String? mensagemErro;   // Nome usado na View
  String? fotoCaminho;    // Nome usado na View (simula o caminho do arquivo)

  // 3. MANTER PROPRIEDADES DE CONTROLE
  String tipoVidroSelecionado = 'Transparente'; // Nome atualizado
  bool isLoading = false;

  // Tipos de vidro
  List<String> tiposDisponiveis = ['Transparente', 'Verde', 'Marrom', 'Misto'];


  // --- FUNÇÕES DE CONTROLE ---
  void setTipoVidro(String novoTipo) {
    tipoVidroSelecionado = novoTipo;
    notifyListeners();
  }

  void setFotoCaminho(String? caminho) {
    fotoCaminho = caminho;
    notifyListeners();
  }

  void setLoading(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  void setStatus(String? sucesso, String? erro) {
    mensagemSucesso = sucesso;
    mensagemErro = erro;
    notifyListeners();
  }

  // Limpa o formulário
  void resetForm() {
    pesoController.clear();
    localController.clear();
    observacoesController.clear();
    tipoVidroSelecionado = 'Transparente';
    fotoCaminho = null;
    mensagemSucesso = null;
    mensagemErro = null;
    isLoading = false;
    notifyListeners();
  }
}