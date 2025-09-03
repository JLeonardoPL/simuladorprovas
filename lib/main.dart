import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/quiz_provider.dart';
import 'screens/home_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';

/// Ponto de entrada do aplicativo.
///
/// Esta classe inicializa o [MaterialApp] e registra as rotas
/// principais. Também envolve a aplicação com um [ChangeNotifierProvider]
/// para gerenciar o estado do quiz (perguntas, progresso e pontuação).
void main() {
  runApp(const MyApp());
}

/// Widget raiz do aplicativo.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => QuizProvider(),
      child: MaterialApp(
        title: 'Simulador Gamificado',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        // Rota inicial do app. A tela Home apresenta as categorias de prova.
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          '/quiz': (context) => const QuizScreen(),
          '/result': (context) => const ResultScreen(),
        },
      ),
    );
  }
}