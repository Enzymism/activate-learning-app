import 'package:flutter/material.dart';
import 'package:activate_learning_app/core/models/quiz.dart';
import 'package:activate_learning_app/core/services/quiz_service.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';
import 'package:activate_learning_app/core/utils/exceptions.dart';

class QuizProvider extends ChangeNotifier {
  final QuizService _service;
  List<QuizQuestion> _questions = [];
  QuizResult? _currentResult;
  bool _isLoading = false;
  String? _error;

  QuizProvider(this._service);

  List<QuizQuestion> get questions => _questions;
  QuizResult? get currentResult => _currentResult;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchQuizQuestions(String quizId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.getQuizQuestions(quizId);

      if (response.isSuccess) {
        _questions = response.data!;
      } else {
        _error = response.error;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> submitQuizAnswers(
    String quizId,
    Map<String, String> answers,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.submitQuizAnswers(quizId, answers);

      if (response.isSuccess) {
        _currentResult = response.data!;
      } else {
        _error = response.error;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getUserQuizResults(
    String userId,
    String? courseId,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.getUserQuizResults(userId, courseId);

      if (response.isSuccess) {
        // Handle results as needed
      } else {
        _error = response.error;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void resetQuiz() {
    _questions = [];
    _currentResult = null;
    _error = null;
    notifyListeners();
  }
}
