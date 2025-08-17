import 'package:activate_learning_app/models/course_category.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Service class for managing course categories
class CategoryService with ChangeNotifier {
  List<CourseCategory> _categories = [];
  bool _isLoading = false;
  String? _error;

  /// List of all categories
  List<CourseCategory> get categories => List.unmodifiable(_categories);
  
  /// Loading state
  bool get isLoading => _isLoading;
  
  /// Error message if any
  String? get error => _error;

  /// Updates a category in the local cache
  void updateCategoryInCache(CourseCategory category) {
    final index = _categories.indexWhere((c) => c.id == category.id);
    if (index != -1) {
      final oldCategory = _categories[index];
      // Only update and notify if the category has actually changed
      if (oldCategory != category) {
        _categories[index] = category;
        // Schedule the notification for the next frame
        Future.delayed(Duration.zero, () {
          if (hasListeners) {
            notifyListeners();
          }
        });
      }
    }
  }

  /// Fetches all categories from the API
  Future<void> fetchCategories() async {
    if (_isLoading) return; // Prevent duplicate calls
    
    _isLoading = true;
    _error = null;
    
    // Schedule the notification for the next frame
    Future.delayed(Duration.zero, () {
      if (hasListeners) {
        notifyListeners();
      }
    });

    try {
      // In a real app, replace this with actual API call
      // _categories = await CourseCategory.fetchCategories(
      //   apiUrl: 'https://api.example.com',
      //   authToken: 'your-auth-token',
      // );
      
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      // Sample data - replace with actual API call
      _categories = [
        CourseCategory(
          id: '1',
          title: 'Technology',
          description: 'Learn to build modern web applications',
          imageUrl: 'assets/images/webdev.jpg',
          instructorImage: 'assets/images/instructors/jane_smith.jpg',
          rating: 4.7,
          enrolledStudents: 12500,
          instructor: 'Maxwell Agyemang',
          category: 'Technology',
          duration: '12 weeks',
          level: 'Beginner',
          isPopular: true,
          courseCount: 15,
          skills: ['HTML', 'CSS', 'JavaScript', 'React', 'Node.js'],
          prerequisites: ['Basic computer skills', 'Basic web development knowledge', 'Basic programming knowledge'],
          tags: ['web', 'development', 'programming'],
          estimatedHours: 60,
          
        ),
        CourseCategory(
          id: '2',
          title: 'Metal Works',
          description: 'Learn to build modern software applications',
          imageUrl: 'assets/images/w3.jpeg',
          instructorImage: 'assets/images/instructors/w3.jpeg',
          rating: 4.5,
          enrolledStudents: 100,
          instructor: 'Alex Kwei',
          category: 'Technology',
          duration: '12 weeks',
          level: 'Intermediate',
          courseCount: 5,
          isPopular: true,
          skills: ['Fabrication', 'Welding', 'Blacksmithing'],
          prerequisites: ['Basic knowledge'],
          tags: ['sample', 'category'],
          estimatedHours: 20,
          
        ),
        CourseCategory(
          id: 'sample-3',
          title: 'Wood Works',
          description: 'Carpentry and other Wood works',
          imageUrl: 'assets/images/c1.jpg',
          instructorImage: 'assets/images/instructors/sample_instructor.jpg',
          rating: 4.5,
          enrolledStudents: 100,
          instructor: 'Oware Ackon',
          category: 'Vocational',
          duration: '12 weeks',
          level: 'Beginner',
          courseCount: 5,
          isPopular: true,
          skills: ['Carpentry', 'Furniture', 'Roofing works'],
          prerequisites: ['Basic knowledge'],
          tags: ['sample', 'category'],
          estimatedHours: 20,
          
        ),
        CourseCategory(
          id: 'sample-4',
          title: 'Agriculture',
          description: 'Farming and other agricultural works',
          imageUrl: 'assets/images/p2.jpeg',
          instructorImage: 'assets/images/instructors/sample_instructor.jpg',
          rating: 4.5,
          enrolledStudents: 100,
          instructor: 'Patience Ackon',
          category: 'Agriculture',
          duration: '12 weeks',
          level: 'Beginner',
          courseCount: 5,
          isPopular: true,
          skills: ['Farming', 'Poultry', 'Fishery', 'Livestock', 'Agronomy'],
          prerequisites: ['Basic Agric knowledge'],
          tags: ['sample', 'category'],
          estimatedHours: 20,
          
        ),
        // Add more sample categories as needed
      ];
      
      _error = null;
    } catch (e) {
      _error = 'Failed to load categories: $e';
      if (kDebugMode) {
        print('Error fetching categories: $e');
      }
    } finally {
      _isLoading = false;
      // Schedule the notification for the next frame
      Future.delayed(Duration.zero, () {
        if (hasListeners) {
          notifyListeners();
        }
      });
    }
  }

  /// Fetches a single category by ID
  Future<CourseCategory?> getCategoryById(String id) async {
    try {
      // Try to find in local cache first
      try {
        return _categories.firstWhere(
          (cat) => cat.id == id,
        );
      } catch (e) {
        if (kDebugMode) {
          print('Category not found in local cache, trying to fetch fresh data');
        }
      }
      
      // In a real app, you would fetch from API here if not found locally
      // For now, we'll return a sample category with the given ID
      return CourseCategory(
        id: 'sample-$id',
        title: 'Sample Category $id',
        description: 'This is a sample category',
        imageUrl: 'assets/images/placeholder.png',
        instructorImage: 'assets/images/instructors/sample_instructor.jpg',
        rating: 4.5,
        enrolledStudents: 100,
        instructor: 'Sample Instructor',
        category: 'General',
        duration: '4 weeks',
        level: 'Beginner',
        courseCount: 5,
        isPopular: true,
        skills: ['Skill 1', 'Skill 2'],
        prerequisites: ['Basic knowledge'],
        tags: ['sample', 'category'],
        estimatedHours: 20,
      );
    } catch (e) {
      _error = 'Failed to load category: $e';
      if (kDebugMode) {
        print('Error in getCategoryById: $e');
      }
      return null;
    }
  }

  /// Adds a new category
  Future<bool> addCategory(CourseCategory category) async {
    try {
      _isLoading = true;
      notifyListeners();

      // In a real app, save to API first
      // final saved = await category.save(
      //   apiUrl: 'https://api.example.com',
      //   authToken: 'your-auth-token',
      // );
      
      // For demo, just add to local list
      final saved = category.copyWith(id: DateTime.now().millisecondsSinceEpoch.toString());
      _categories = [..._categories, saved];
      
      return true;
    } catch (e) {
      _error = 'Failed to add category: $e';
      if (kDebugMode) {
        print('Error adding category: $e');
      }
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Updates an existing category
  Future<bool> updateCategory(CourseCategory category) async {
    try {
      _isLoading = true;
      notifyListeners();

      // In a real app, update via API first
      // final updated = await category.save(
      //   apiUrl: 'https://api.example.com',
      //   authToken: 'your-auth-token',
      // );
      
      // For demo, update in local list
      final index = _categories.indexWhere((c) => c.id == category.id);
      if (index == -1) throw Exception('Category not found');
      
      _categories = [
        ..._categories.sublist(0, index),
        category,
        ..._categories.sublist(index + 1),
      ];
      
      return true;
    } catch (e) {
      _error = 'Failed to update category: $e';
      if (kDebugMode) {
        print('Error updating category: $e');
      }
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Deletes a category
  Future<bool> deleteCategory(String id) async {
    try {
      _isLoading = true;
      notifyListeners();

      // In a real app, delete from API first
      // final success = await category.delete(
      //   apiUrl: 'https://api.example.com',
      //   authToken: 'your-auth-token',
      // );
      
      // For demo, just remove from local list
      _categories = _categories.where((c) => c.id != id).toList();
      
      return true;
    } catch (e) {
      _error = 'Failed to delete category: $e';
      if (kDebugMode) {
        print('Error deleting category: $e');
      }
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Searches categories by query
  List<CourseCategory> searchCategories(String query) {
    if (query.isEmpty) return [];
    
    final lowercaseQuery = query.toLowerCase();
    return _categories.where((category) {
      return category.title.toLowerCase().contains(lowercaseQuery) ||
          category.description.toLowerCase().contains(lowercaseQuery) ||
          category.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery)) ||
          category.skills.any((skill) => skill.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  /// Gets popular categories
  List<CourseCategory> get popularCategories => 
      _categories.where((c) => c.isPopular).toList();
      
  /// Gets categories by level
  List<CourseCategory> getCategoriesByLevel(String level) => 
      _categories.where((c) => c.level.toLowerCase() == level.toLowerCase()).toList();
      
  /// Gets related categories
  List<CourseCategory> getRelatedCategories(CourseCategory category) {
    // In a real app, this would be based on tags, skills, etc.
    return _categories
        .where((c) => c.id != category.id && c.level == category.level)
        .take(3)
        .toList();
  }

  /// Gets a course by ID
  Future<CourseCategory> getCourseById(String courseId) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    
    // Find the course in categories or return a default one
    for (final category in categories) {
      if (category.id == courseId) {
        return category;
      }
    }
    
    return CourseCategory(
      id: 'not-found',
      title: 'Course Not Found',
      description: 'The requested course could not be found.',
      imageUrl: '',
      instructor: 'Unknown',
      instructorImage: '',
      category: 'General',
      duration: 'N/A',
      level: 'Unknown',
      courseCount: 0,
      isPopular: false,
      skills: [],
      prerequisites: [],
      tags: [],
      estimatedHours: 0,
    );
  }
}
