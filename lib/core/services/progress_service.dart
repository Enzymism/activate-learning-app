import 'package:activate_learning_app/core/models/progress.dart';
import 'package:activate_learning_app/core/repositories/progress_repository.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';

class ProgressService {
  final ProgressRepository _repository;

  ProgressService(this._repository);

  Future<ApiResponse<CourseProgress>> getCourseProgress(
    String courseId,
    String userId,
  ) async {
    return await _repository.getCourseProgress(courseId, userId);
  }

  Future<ApiResponse<CourseProgress>> updateLessonProgress(
    String courseId,
    String userId,
    String lessonId,
    double progress,
  ) async {
    return await _repository.updateLessonProgress(
      courseId,
      userId,
      lessonId,
      progress,
    );
  }

  Future<ApiResponse<CourseProgress>> markLessonAsCompleted(
    String courseId,
    String userId,
    String lessonId,
  ) async {
    return await _repository.markLessonAsCompleted(
      courseId,
      userId,
      lessonId,
    );
  }

  Future<ApiResponse<CourseProgress>> markQuizAsCompleted(
    String courseId,
    String userId,
    String quizId,
    int pointsEarned,
  ) async {
    return await _repository.markQuizAsCompleted(
      courseId,
      userId,
      quizId,
      pointsEarned,
    );
  }

  Future<ApiResponse<List<CourseProgress>>> getUserProgress(
    String userId,
    String? courseId,
  ) async {
    return await _repository.getUserProgress(userId, courseId);
  }
}
