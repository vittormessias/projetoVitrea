// lib/views/login_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:glass/glass.dart';
import '../controllers/login_controller.dart';

class LoginView extends StatefulWidget {
  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final Color primaryColor = Color(0xFF18A558);
  final Color secondaryColor = Color(0xFF00C9FF);

  @override
  Widget build(BuildContext context) {
    // É essencial que o LoginController tenha os métodos setEmail, setSenha e fazerLogin
    final controller = Provider.of<LoginController>(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 1. Fundo com Gradiente
          Container(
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
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
                child: Column(
                  children: [
                    _buildLogoArea(),
                    SizedBox(height: 30),
                    Text(
                      'VÍTREA',
                      style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3))
                          ]
                      ),
                    ),
                    Text(
                      'Sign in to continue',
                      style: TextStyle(fontSize: 18, color: Colors.white70),
                    ),
                    SizedBox(height: 40),
                    _buildLoginFormCard(controller, context),
                    SizedBox(height: 20),
                    _buildLinkOptions(context, controller),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoArea() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
          ),
          child: Icon(Icons.recycling, size: 40, color: primaryColor),
        ),
      ],
    );
  }

  Widget _buildLoginFormCard(LoginController controller, BuildContext context) {
    return Container(
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.white.withOpacity(0.3),
        border: Border.all(color: Colors.white38),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Mensagem de Erro
          if (controller.model.mensagemErro.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                controller.model.mensagemErro,
                style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
              ),
            ),

          // Campo de Email
          _buildInputField(
            label: 'Email',
            icon: Icons.mail_outline,
            hint: 'you@example.com',
            onChanged: (value) => controller.setEmail(value),
          ),

          SizedBox(height: 20),

          // Campo de Senha
          _buildInputField(
            label: 'Password',
            icon: Icons.lock_outline,
            hint: '********',
            isPassword: true,
            onChanged: (value) => controller.setSenha(value),
          ),

          SizedBox(height: 30),

          // Botão Sign In
          ElevatedButton(
            onPressed: controller.model.isLoading
                ? null
                : () => controller.fazerLogin(context), // <--- MÉTODO CORRIGIDO
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, 55),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 5,
            ),
            child: controller.model.isLoading
                ? CircularProgressIndicator(color: Colors.white)
                : Text('Sign in', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    ).asGlass(
      clipBorderRadius: BorderRadius.circular(25),
      tintColor: Colors.white.withOpacity(0.1),
      blurX: 15,
      blurY: 15,
    );
  }

  Widget _buildInputField({
    required String label,
    required IconData icon,
    required String hint,
    required ValueChanged<String> onChanged,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 8),
        TextField(
          onChanged: onChanged,
          obscureText: isPassword,
          style: TextStyle(color: Colors.black87),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade500),
            prefixIcon: Icon(icon, color: primaryColor),
            filled: true,
            fillColor: Colors.white.withOpacity(0.9),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 10),
          ),
        ),
      ],
    );
  }

  Widget _buildLinkOptions(BuildContext context, LoginController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextButton(
          onPressed: () { /* Ação para esquecer a senha */ },
          child: Text(
            'Forgot password?',
            style: TextStyle(color: Colors.white, decoration: TextDecoration.underline),
          ),
        ),
        Text(' · ', style: TextStyle(color: Colors.white70)),
        TextButton(
          onPressed: () => controller.navegarParaCadastro(context),
          child: Text(
            'Sign up',
            style: TextStyle(color: Colors.white, decoration: TextDecoration.underline),
          ),
        ),
      ],
    );
  }
}