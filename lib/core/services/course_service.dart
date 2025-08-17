import 'package:activate_learning_app/core/models/course.dart';
import 'package:activate_learning_app/core/repositories/course_repository.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';

class CourseService {
  final CourseRepository _repository;

  CourseService(this._repository);

  Future<ApiResponse<List<Course>>> getCourses({
    String? category,
    String? searchQuery,
    int? page = 1,
    int? pageSize = 10,
  }) async {
    return await _repository.getCourses(
      category: category,
      searchQuery: searchQuery,
      page: page,
      pageSize: pageSize,
    );
  }

  Future<ApiResponse<Course>> getCourse(String courseId) async {
    return await _repository.getCourse(courseId);
  }

  Future<ApiResponse<Course>> createCourse(Course course) async {
    return await _repository.createCourse(course);
  }

  Future<ApiResponse<Course>> updateCourse(String courseId, Course course) async {
    return await _repository.updateCourse(courseId, course);
  }

  Future<ApiResponse<void>> deleteCourse(String courseId) async {
    return await _repository.deleteCourse(courseId);
  }

  Future<ApiResponse<List<Course>>> getEnrolledCourses(String userId) async {
    return await _repository.getEnrolledCourses(userId);
  }

  Future<ApiResponse<Course>> enrollInCourse(String courseId) async {
    return await _repository.enrollInCourse(courseId);
  }

  Future<ApiResponse<Course>> unenrollFromCourse(String courseId) async {
    return await _repository.unenrollFromCourse(courseId);
  }

  Future<ApiResponse<Course>> updateProgress(
    String courseId,
    double progress,
  ) async {
    return await _repository.updateProgress(courseId, progress);
  }
}
