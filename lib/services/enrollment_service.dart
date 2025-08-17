import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import '../models/course_category.dart';
import 'category_service.dart';

class EnrollmentService extends ChangeNotifier {
  final List<CourseCategory> _enrolledCourses = [];

  List<CourseCategory> get enrolledCourses => List.unmodifiable(_enrolledCourses);

  bool isEnrolled(String courseId) {
    return _enrolledCourses.any((course) => course.id == courseId);
  }

  void enrollCourse(CourseCategory course) {
    if (!isEnrolled(course.id)) {
      _enrolledCourses.add(course);
      notifyListeners();
    }
  }

  void unenrollCourse(String courseId) {
    _enrolledCourses.removeWhere((course) => course.id == courseId);
    notifyListeners();
  }

  Future<void> enrollInCourse(BuildContext _context, String courseId) async {
    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    
      // In a real app, this would call your backend API
      debugPrint('Enrolled in course $courseId');
    
      // Check if already enrolled
      if (!_enrolledCourses.any((course) => course.id == courseId)) {
        // Get the course details from CategoryService
        final course = await Provider.of<CategoryService>(_context, listen: false)
            .getCourseById(courseId);
          
        // Add to enrolled courses
        _enrolledCourses.add(course);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error enrolling in course: $e');
      rethrow;
    }
  }
}
