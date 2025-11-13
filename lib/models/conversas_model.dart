// lib/models/conversas_model.dart

class Conversa {
  final String interlocutor;
  final String ultimaMensagem;
  final String hora;
  final bool naoLida;

  Conversa({
    required this.interlocutor,
    required this.ultimaMensagem,
    required this.hora,
    this.naoLida = false,
  });
}

class ConversasModel {
  List<Conversa> listaConversas = [
    // Lista vazia para exibir o placeholder
  ];

  bool isLoading = false;
}