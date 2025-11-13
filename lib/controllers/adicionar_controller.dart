// lib/controllers/adicionar_controller.dart

import 'package:flutter/material.dart';
import '../models/adicionar_model.dart';
import '../services/api_service.dart';

class AdicionarController with ChangeNotifier {
  final AdicionarModel model = AdicionarModel();
  final ApiService _apiService = ApiService();

  AdicionarModel get modelInstance => model;

  // Função auxiliar que o Widget usa para mudar o tipo
  void setTipoVidro(String novoTipo) {
    model.setTipoVidro(novoTipo);
  }

  // Simula a adição de foto
  void adicionarFoto() {
    // Simula a lógica de picking (por exemplo, após escolher uma foto)
    if (model.fotoCaminho == null) {
      model.setFotoCaminho("Caminho/para/nova/foto.jpg");
    } else {
      model.setFotoCaminho(null); // Remove a foto
    }
  }

  // Função para lidar com o envio do formulário
  Future<void> registrarReciclagem(BuildContext context) async {
    final pesoText = model.pesoController.text.replaceAll(',', '.');
    final double? peso = double.tryParse(pesoText);

    // 1. Validação
    if (peso == null || peso <= 0.0) {
      model.setStatus(null, 'O peso do vidro deve ser um número maior que zero!');
      return;
    }

    // 2. Iniciar upload
    model.setLoading(true);
    model.setStatus(null, null); // Limpa mensagens anteriores

    try {
      final success = await _apiService.registerRecycling(
        kgVidro: peso,
        tipoVidro: model.tipoVidroSelecionado,
      );

      if (success) {
        model.setStatus('Reciclagem registrada com sucesso! +10 pontos!', null);
        model.resetForm(); // Limpa os campos após sucesso
      } else {
        model.setStatus(null, 'Falha ao registrar. Tente novamente mais tarde.');
      }
    } catch (e) {
      model.setStatus(null, 'Erro de conexão. Verifique sua rede.');
    } finally {
      model.setLoading(false);
    }
  }
}