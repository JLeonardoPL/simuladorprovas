/// Modelo que representa uma questão de prova.
///
/// Cada questão contém o texto da pergunta, uma lista de opções,
/// o índice da alternativa correta e uma explicação opcional.
class Question {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  Question({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  /// Cria uma instância de [Question] a partir de um mapa JSON.
  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      question: json['question'] as String,
      options: List<String>.from(json['options'] as List),
      correctIndex: json['correct_index'] as int,
      explanation: json['explanation'] as String? ?? '',
    );
  }
}