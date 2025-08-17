import 'package:activate_learning_app/core/models/quiz.dart';
import 'package:activate_learning_app/core/services/api_service.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';

class QuizRepository {
  final ApiService _apiService;

  QuizRepository(this._apiService);

  Future<ApiResponse<List<QuizQuestion>>> getQuizQuestions(String quizId) async {
    try {
      final response = await _apiService.get<List<dynamic>>(
        '${Constants.coursesEndpoint}/quiz/$quizId/questions',
      );

      if (response.isSuccess) {
        final questions = (response.data as List)
            .map((json) => QuizQuestion.fromJson(json))
            .toList();
        return ApiResponse.success(questions);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<QuizResult>> submitQuizAnswers(
    String quizId,
    Map<String, String> answers,
  ) async {
    try {
      final response = await _apiService.post<dynamic>(
        '${Constants.coursesEndpoint}/quiz/$quizId/submit',
        data: {
          'answers': answers,
        },
      );

      if (response.isSuccess) {
        return ApiResponse.success(QuizResult.fromJson(response.data));
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<List<QuizResult>>> getUserQuizResults(
    String userId,
    String? courseId,
  ) async {
    try {
      final response = await _apiService.get<List<dynamic>>(
        '${Constants.progressEndpoint}/user/$userId/quiz-results',
        queryParameters: {
          'courseId': courseId,
        },
      );

      if (response.isSuccess) {
        final results = (response.data as List)
            .map((json) => QuizResult.fromJson(json))
            .toList();
        return ApiResponse.success(results);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }
}
