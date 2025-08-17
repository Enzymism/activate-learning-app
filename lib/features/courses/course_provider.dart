import 'package:flutter/material.dart';
import 'package:activate_learning_app/core/models/course.dart';
import 'package:activate_learning_app/core/services/course_service.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';
import 'package:activate_learning_app/core/utils/exceptions.dart';

import 'package:flutter/foundation.dart';

class CourseProvider extends ChangeNotifier {
  final CourseService _service;
  List<Course> _courses = [];
  Course? _selectedCourse;
  bool _isLoading = false;
  String? _error;

  CourseProvider(this._service);

  List<Course> get courses => _courses;
  Course? get selectedCourse => _selectedCourse;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchCourses({
    String? category,
    String? searchQuery,
    int? page = 1,
    int? pageSize = 10,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.getCourses(
        category: category,
        searchQuery: searchQuery,
        page: page,
        pageSize: pageSize,
      );

      if (response.isSuccess) {
        _courses = response.data!;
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

  Future<void> fetchCourse(String courseId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.getCourse(courseId);

      if (response.isSuccess) {
        _selectedCourse = response.data!;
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

  Future<void> createCourse(Course course) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.createCourse(course);

      if (response.isSuccess) {
        _courses.add(response.data!);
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

  Future<void> updateCourse(String courseId, Course course) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.updateCourse(courseId, course);

      if (response.isSuccess) {
        final updatedCourse = response.data!;
        _courses = _courses.map((c) =>
            c.id == courseId ? updatedCourse : c).toList();
        if (_selectedCourse?.id == courseId) {
          _selectedCourse = updatedCourse;
        }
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

  Future<void> deleteCourse(String courseId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.deleteCourse(courseId);

      if (response.isSuccess) {
        _courses.removeWhere((c) => c.id == courseId);
        if (_selectedCourse?.id == courseId) {
          _selectedCourse = null;
        }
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

  Future<void> enrollInCourse(String courseId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.enrollInCourse(courseId);

      if (response.isSuccess) {
        final enrolledCourse = response.data!;
        _courses = _courses.map((c) =>
            c.id == courseId ? enrolledCourse : c).toList();
        if (_selectedCourse?.id == courseId) {
          _selectedCourse = enrolledCourse;
        }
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

  Future<void> unenrollFromCourse(String courseId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.unenrollFromCourse(courseId);

      if (response.isSuccess) {
        final unenrolledCourse = response.data!;
        _courses = _courses.map((c) =>
            c.id == courseId ? unenrolledCourse : c).toList();
        if (_selectedCourse?.id == courseId) {
          _selectedCourse = unenrolledCourse;
        }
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

  Future<void> updateProgress(String courseId, double progress) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.updateProgress(courseId, progress);

      if (response.isSuccess) {
        final updatedCourse = response.data!;
        _courses = _courses.map((c) =>
            c.id == courseId ? updatedCourse : c).toList();
        if (_selectedCourse?.id == courseId) {
          _selectedCourse = updatedCourse;
        }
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
}