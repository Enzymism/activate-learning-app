class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String? explanation;
  final int points;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswer,
    this.explanation,
    this.points = 1,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'],
      question: json['question'],
      options: List<String>.from(json['options']),
      correctAnswer: json['correctAnswer'],
      explanation: json['explanation'],
      points: json['points'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question': question,
      'options': options,
      'correctAnswer': correctAnswer,
      'explanation': explanation,
      'points': points,
    };
  }

  QuizQuestion copyWith({
    String? id,
    String? question,
    List<String>? options,
    String? correctAnswer,
    String? explanation,
    int? points,
  }) {
    return QuizQuestion(
      id: id ?? this.id,
      question: question ?? this.question,
      options: options ?? this.options,
      correctAnswer: correctAnswer ?? this.correctAnswer,
      explanation: explanation ?? this.explanation,
      points: points ?? this.points,
    );
  }
}

class QuizResult {
  final String quizId;
  final int totalQuestions;
  final int correctAnswers;
  final int points;
  final double percentage;
  final List<QuizQuestion> answeredQuestions;
  final DateTime completedAt;

  QuizResult({
    required this.quizId,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.points,
    required this.percentage,
    required this.answeredQuestions,
    required this.completedAt,
  });

  factory QuizResult.fromJson(Map<String, dynamic> json) {
    return QuizResult(
      quizId: json['quizId'],
      totalQuestions: json['totalQuestions'],
      correctAnswers: json['correctAnswers'],
      points: json['points'],
      percentage: (json['percentage'] ?? 0.0).toDouble(),
      answeredQuestions: (json['answeredQuestions'] as List)
          .map((q) => QuizQuestion.fromJson(q))
          .toList(),
      completedAt: DateTime.parse(json['completedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'quizId': quizId,
      'totalQuestions': totalQuestions,
      'correctAnswers': correctAnswers,
      'points': points,
      'percentage': percentage,
      'answeredQuestions': answeredQuestions.map((q) => q.toJson()).toList(),
      'completedAt': completedAt.toIso8601String(),
    };
  }

  QuizResult copyWith({
    String? quizId,
    int? totalQuestions,
    int? correctAnswers,
    int? points,
    double? percentage,
    List<QuizQuestion>? answeredQuestions,
    DateTime? completedAt,
  }) {
    return QuizResult(
      quizId: quizId ?? this.quizId,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      points: points ?? this.points,
      percentage: percentage ?? this.percentage,
      answeredQuestions: answeredQuestions ?? this.answeredQuestions,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  String get grade {
    if (percentage >= 90) return 'A';
    if (percentage >= 80) return 'B';
    if (percentage >= 70) return 'C';
    if (percentage >= 60) return 'D';
    return 'F';
  }

  bool get isPassed => percentage >= 60;
}
