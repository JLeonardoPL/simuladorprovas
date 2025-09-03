import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/quiz_provider.dart';

/// Tela inicial que apresenta as categorias de simulados disponíveis.
///
/// Cada item da lista corresponde a um conjunto de questões armazenado
/// em `assets/questions/<categoria>.json`. Ao tocar em uma categoria,
/// o app carrega as perguntas e navega para a tela de quiz.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> _categories = const [
    {'id': 'enem', 'name': 'ENEM'},
    {'id': 'concursos', 'name': 'Concursos Públicos'},
    {'id': 'certificacoes', 'name': 'Certificações'},
    {'id': 'exames', 'name': 'Exames Internacionais'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulador Gamificado'),
      ),
      body: ListView.builder(
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final cat = _categories[index];
          return ListTile(
            title: Text(cat['name']!),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () async {
              final provider = Provider.of<QuizProvider>(context, listen: false);
              // Carrega perguntas da categoria selecionada
              await provider.loadQuestions(cat['id']!);
              // Navega para a tela do quiz
              if (context.mounted) {
                Navigator.pushNamed(context, '/quiz');
              }
            },
          );
        },
      ),
    );
  }
}