// test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Certifique-se de que o import para o main.dart está correto
import 'package:vitrea_app_final/main.dart'; // Ajuste o nome do seu projeto conforme necessário

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MeuAplicativo()); // <<-- CORREÇÃO AQUI

    // Verify that our counter starts at 0.
    // ... (resto do código de teste)
  });
}