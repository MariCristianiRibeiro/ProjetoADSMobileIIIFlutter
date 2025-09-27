import 'dart:async';
import 'package:flutter/material.dart';
import 'login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Variável para controlar a opacidade da imagem
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    // Damos um pequeno tempo para a animação de fade in começar
    Timer(const Duration(milliseconds: 200), () {
      setState(() {
        _opacity = 1.0; // Torna a imagem visível
      });
    });

    // Temporizador para navegar para a próxima tela
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        // Widget que anima a mudança de opacidade
        child: AnimatedOpacity(
          duration: const Duration(seconds: 3), // Duração do "fade in"
          opacity: _opacity, // Controla a visibilidade (de 0.0 a 1.0)
          curve: Curves.easeIn, // Efeito de aceleração da animação
          child: Image.asset(
            'assets/images/CuboMagico.gif', 
            width: 200,
            height: 200,
          ),
        ),
      ),
    );
  }
}

