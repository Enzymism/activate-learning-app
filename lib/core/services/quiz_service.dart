import 'package:activate_learning_app/core/models/quiz.dart';
import 'package:activate_learning_app/core/repositories/quiz_repository.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';

class QuizService {
  final QuizRepository _repository;

  QuizService(this._repository);

  Future<ApiResponse<List<QuizQuestion>>> getQuizQuestions(String quizId) async {
    return await _repository.getQuizQuestions(quizId);
  }

  Future<ApiResponse<QuizResult>> submitQuizAnswers(
    String quizId,
    Map<String, String> answers,
  ) async {
    return await _repository.submitQuizAnswers(quizId, answers);
  }

  Future<ApiResponse<List<QuizResult>>> getUserQuizResults(
    String userId,
    String? courseId,
  ) async {
    return await _repository.getUserQuizResults(userId, courseId);
  }
}
