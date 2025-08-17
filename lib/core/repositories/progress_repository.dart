import 'package:activate_learning_app/core/models/progress.dart';
import 'package:activate_learning_app/core/services/api_service.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';

class ProgressRepository {
  final ApiService _apiService;

  ProgressRepository(this._apiService);

  Future<ApiResponse<CourseProgress>> getCourseProgress(
    String courseId,
    String userId,
  ) async {
    try {
      final response = await _apiService.get<dynamic>(
        '${Constants.progressEndpoint}/course/$courseId/user/$userId',
      );

      if (response.isSuccess) {
        return ApiResponse.success(CourseProgress.fromJson(response.data));
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<CourseProgress>> updateLessonProgress(
    String courseId,
    String userId,
    String lessonId,
    double progress,
  ) async {
    try {
      final response = await _apiService.put<dynamic>(
        '${Constants.progressEndpoint}/course/$courseId/user/$userId/lesson/$lessonId',
        data: {
          'progress': progress,
        },
      );

      if (response.isSuccess) {
        return ApiResponse.success(CourseProgress.fromJson(response.data));
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<CourseProgress>> markLessonAsCompleted(
    String courseId,
    String userId,
    String lessonId,
  ) async {
    try {
      final response = await _apiService.post<dynamic>(
        '${Constants.progressEndpoint}/course/$courseId/user/$userId/lesson/$lessonId/complete',
      );

      if (response.isSuccess) {
        return ApiResponse.success(CourseProgress.fromJson(response.data));
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<CourseProgress>> markQuizAsCompleted(
    String courseId,
    String userId,
    String quizId,
    int pointsEarned,
  ) async {
    try {
      final response = await _apiService.post<dynamic>(
        '${Constants.progressEndpoint}/course/$courseId/user/$userId/quiz/$quizId/complete',
        data: {
          'pointsEarned': pointsEarned,
        },
      );

      if (response.isSuccess) {
        return ApiResponse.success(CourseProgress.fromJson(response.data));
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<List<CourseProgress>>> getUserProgress(
    String userId,
    String? courseId,
  ) async {
    try {
      final response = await _apiService.get<List<dynamic>>(
        '${Constants.progressEndpoint}/user/$userId',
        queryParameters: {
          'courseId': courseId,
        },
      );

      if (response.isSuccess) {
        final progressList = (response.data as List)
            .map((json) => CourseProgress.fromJson(json))
            .toList();
        return ApiResponse.success(progressList);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }
}
