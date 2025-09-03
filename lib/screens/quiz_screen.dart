import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/quiz_provider.dart';

/// Tela que exibe uma pergunta por vez e as opções de resposta.
///
/// Enquanto o provedor estiver carregando as perguntas, exibe um
/// [CircularProgressIndicator]. Se o usuário responder todas as
/// questões, redireciona automaticamente para a tela de resultado.
class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
      ),
      body: Consumer<QuizProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.hasFinished) {
            // Aguarda um microtask para evitar erro de setState após build
            Future.microtask(() {
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/result');
              }
            });
            return const Center(child: Text('Carregando resultados...'));
          }
          final question = provider.questions[provider.currentIndex];
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Questão ${provider.currentIndex + 1} de ${provider.questions.length}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Text(
                  question.question,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 24),
                // Gera botões para cada opção
                ...List.generate(question.options.length, (i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ElevatedButton(
                      onPressed: () {
                        provider.answer(i);
                      },
                      child: Text(question.options[i]),
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}