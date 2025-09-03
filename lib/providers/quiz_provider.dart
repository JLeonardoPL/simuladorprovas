import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../models/question.dart';

/// Provider responsável por gerenciar o estado do quiz.
///
/// Esta classe carrega perguntas de um arquivo JSON, controla qual
/// pergunta está sendo exibida, calcula a pontuação e informa à UI
/// quando o quiz foi concluído.
class QuizProvider with ChangeNotifier {
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _isLoading = false;

  /// Perguntas carregadas do arquivo JSON.
  List<Question> get questions => _questions;

  /// Índice da pergunta atual (0-based).
  int get currentIndex => _currentIndex;

  /// Pontuação atual do usuário.
  int get score => _score;

  /// Indica se o provider está carregando as perguntas.
  bool get isLoading => _isLoading;

  /// Indica se o quiz terminou (ou seja, o índice atual ultrapassou
  /// o tamanho da lista de perguntas).
  bool get hasFinished => _currentIndex >= _questions.length && _questions.isNotEmpty;

  /// Carrega perguntas a partir de um arquivo JSON localizado em
  /// `assets/questions/<category>.json`. Reseta o índice e a pontuação.
  Future<void> loadQuestions(String category) async {
    _isLoading = true;
    notifyListeners();

    try {
      final String data = await rootBundle.loadString('assets/questions/$category.json');
      final List<dynamic> jsonData = json.decode(data) as List;
      _questions = jsonData.map((e) => Question.fromJson(e as Map<String, dynamic>)).toList();
      _currentIndex = 0;
      _score = 0;
    } catch (e) {
      // Se ocorrer algum erro, definimos a lista como vazia. Em um app real
      // poderíamos mostrar uma mensagem de erro apropriada.
      _questions = [];
      _currentIndex = 0;
      _score = 0;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Processa a resposta do usuário. Se a alternativa selecionada estiver
  /// correta, incrementa a pontuação. Em seguida avança para a próxima
  /// questão. Caso não haja mais questões, dispara a navegação para
  /// a tela de resultados.
  void answer(int selectedIndex) {
    if (_questions.isEmpty) return;
    if (_currentIndex >= _questions.length) return;

    final correctIndex = _questions[_currentIndex].correctIndex;
    if (selectedIndex == correctIndex) {
      _score++;
    }
    _currentIndex++;
    notifyListeners();
  }
}