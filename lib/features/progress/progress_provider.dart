import 'package:flutter/material.dart';
import 'package:activate_learning_app/core/models/progress.dart';
import 'package:activate_learning_app/core/services/progress_service.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';
import 'package:activate_learning_app/core/utils/exceptions.dart';

class ProgressProvider extends ChangeNotifier {
  final ProgressService _service;
  CourseProgress? _currentProgress;
  bool _isLoading = false;
  String? _error;

  ProgressProvider(this._service);

  CourseProgress? get currentProgress => _currentProgress;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchCourseProgress(
    String courseId,
    String userId,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.getCourseProgress(courseId, userId);

      if (response.isSuccess) {
        _currentProgress = response.data!;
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

  Future<void> updateLessonProgress(
    String courseId,
    String userId,
    String lessonId,
    double progress,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.updateLessonProgress(
        courseId,
        userId,
        lessonId,
        progress,
      );

      if (response.isSuccess) {
        _currentProgress = response.data!;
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

  Future<void> markLessonAsCompleted(
    String courseId,
    String userId,
    String lessonId,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.markLessonAsCompleted(
        courseId,
        userId,
        lessonId,
      );

      if (response.isSuccess) {
        _currentProgress = response.data!;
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

  Future<void> markQuizAsCompleted(
    String courseId,
    String userId,
    String quizId,
    int pointsEarned,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.markQuizAsCompleted(
        courseId,
        userId,
        quizId,
        pointsEarned,
      );

      if (response.isSuccess) {
        _currentProgress = response.data!;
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

  Future<void> fetchUserProgress(
    String userId,
    String? courseId,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.getUserProgress(userId, courseId);

      if (response.isSuccess) {
        // Handle progress list as needed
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

  void resetProgress() {
    _currentProgress = null;
    _error = null;
    notifyListeners();
  }
}
