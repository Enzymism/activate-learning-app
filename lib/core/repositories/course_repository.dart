import 'package:activate_learning_app/core/models/course.dart';
import 'package:activate_learning_app/core/models/user.dart';
import 'package:activate_learning_app/core/services/api_service.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';
import 'package:activate_learning_app/core/utils/constants.dart';

class CourseRepository {
  final ApiService _apiService;

  CourseRepository(this._apiService);

  Future<ApiResponse<List<Course>>> getCourses({
    String? category,
    String? searchQuery,
    int? page = 1,
    int? pageSize = 10,
  }) async {
    try {
      final response = await _apiService.get<List<dynamic>>(
        Constants.coursesEndpoint,
        queryParameters: {
          'category': category,
          'search': searchQuery,
          'page': page,
          'pageSize': pageSize,
        },
      );

      if (response.isSuccess) {
        final courses = (response.data as List)
            .map((json) => Course.fromJson(json))
            .toList();
        return ApiResponse.success(courses);
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<Course>> getCourse(String courseId) async {
    try {
      final response = await _apiService.get<dynamic>(
        '${Constants.coursesEndpoint}/$courseId',
      );

      if (response.isSuccess) {
        return ApiResponse.success(Course.fromJson(response.data));
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<Course>> createCourse(Course course) async {
    try {
      final response = await _apiService.post<dynamic>(
        Constants.coursesEndpoint,
        data: course.toJson(),
      );

      if (response.isSuccess) {
        return ApiResponse.success(Course.fromJson(response.data));
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<Course>> updateCourse(String courseId, Course course) async {
    try {
      final response = await _apiService.put<dynamic>(
        '${Constants.coursesEndpoint}/$courseId',
        data: course.toJson(),
      );

      if (response.isSuccess) {
        return ApiResponse.success(Course.fromJson(response.data));
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<void>> deleteCourse(String courseId) async {
    try {
      final response = await _apiService.delete<dynamic>(
        '${Constants.coursesEndpoint}/$courseId',
      );

      if (response.isSuccess) {
        return ApiResponse.success(null);
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<List<Course>>> getEnrolledCourses(String userId) async {
    try {
      final response = await _apiService.get<List<dynamic>>(
        '${Constants.coursesEndpoint}/user/$userId/enrolled',
      );

      if (response.isSuccess) {
        final courses = (response.data as List)
            .map((json) => Course.fromJson(json))
            .toList();
        return ApiResponse.success(courses);
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<Course>> enrollInCourse(String courseId) async {
    try {
      final response = await _apiService.post<dynamic>(
        '${Constants.coursesEndpoint}/$courseId/enroll',
      );

      if (response.isSuccess) {
        return ApiResponse.success(Course.fromJson(response.data));
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<Course>> unenrollFromCourse(String courseId) async {
    try {
      final response = await _apiService.delete<dynamic>(
        '${Constants.coursesEndpoint}/$courseId/enroll',
      );

      if (response.isSuccess) {
        return ApiResponse.success(Course.fromJson(response.data));
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<Course>> updateProgress(
    String courseId,
    double progress,
  ) async {
    try {
      final response = await _apiService.put<dynamic>(
        '${Constants.progressEndpoint}/$courseId',
        data: {
          'progress': progress,
        },
      );

      if (response.isSuccess) {
        return ApiResponse.success(Course.fromJson(response.data));
      }
      return ApiResponse.error(response.error ?? 'Unknown error');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }
}
