import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Represents a lesson within a course
@immutable
class Lesson {
  final String id;
  final String title;
  final int duration; // in minutes
  final String videoUrl;
  final bool isCompleted;
  final String description;

  const Lesson({
    required this.id,
    required this.title,
    required this.duration,
    required this.videoUrl,
    this.isCompleted = false,
    required this.description,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'],
      title: json['title'],
      duration: json['duration'],
      videoUrl: json['videoUrl'],
      isCompleted: json['isCompleted'] ?? false,
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'duration': duration,
    'videoUrl': videoUrl,
    'isCompleted': isCompleted,
    'description': description,
  };
}

/// Represents a course category in the learning platform.
/// Includes comprehensive details about the category, its statistics, and related metadata.
@immutable
class CourseCategory {
  /// Unique identifier for the category
  final String id;
  
  /// Display name of the category
  final String title;
  
  /// Detailed description of the category
  final String description;
  
  /// URL or path to the category's thumbnail/image
  final String imageUrl;
  
  /// Average rating (0.0 - 5.0)
  final double rating;
  
  /// Number of students enrolled in this category
  final int enrolledStudents;
  
  /// Primary instructor's name
  final String instructor;
  
  /// Instructor's image URL
  final String instructorImage;
  
  /// Category name
  final String category;
  
  /// Duration of courses in this category (e.g., "8 weeks")
  final String duration;
  
  /// Difficulty level (Beginner, Intermediate, Advanced)
  final String level;
  
  /// Whether this is a featured/popular category
  final bool isPopular;
  
  /// Number of courses available in this category
  final int courseCount;
  
  /// List of skills learned in this category
  final List<String> skills;
  
  /// Date when the category was last updated
  final DateTime lastUpdated;
  
  /// Prerequisites for this category
  final List<String> prerequisites;
  
  /// Tags for better categorization and search
  final List<String> tags;
  
  /// Estimated hours to complete
  final int estimatedHours;
  
  /// List of lessons in this category
  final List<Lesson> lessons;

  CourseCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.rating = 0.0,
    this.enrolledStudents = 0,
    required this.instructor,
    required this.instructorImage,
    required this.category,
    required this.duration,
    this.level = 'Beginner',
    this.isPopular = false,
    this.courseCount = 0,
    this.skills = const [],
    DateTime? lastUpdated,
    this.prerequisites = const [],
    this.tags = const [],
    this.estimatedHours = 0,
    this.lessons = const [],
  }) : lastUpdated = lastUpdated ?? DateTime.now().toUtc();

  factory CourseCategory.withCurrentTime({
    required String id,
    required String title,
    required String description,
    required String imageUrl,
    double rating = 0.0,
    int enrolledStudents = 0,
    required String instructor,
    required String instructorImage,
    required String category,
    required String duration,
    String level = 'Beginner',
    bool isPopular = false,
    int courseCount = 0,
    List<String> skills = const [],
    DateTime? lastUpdated,
    List<String> prerequisites = const [],
    List<String> tags = const [],
    int estimatedHours = 0,
    List<Lesson> lessons = const [],
  }) {
    return CourseCategory(
      id: id,
      title: title,
      description: description,
      imageUrl: imageUrl,
      rating: rating,
      enrolledStudents: enrolledStudents,
      instructor: instructor,
      instructorImage: instructorImage,
      category: category,
      duration: duration,
      level: level,
      isPopular: isPopular,
      courseCount: courseCount,
      skills: skills,
      lastUpdated: lastUpdated,
      prerequisites: prerequisites,
      tags: tags,
      estimatedHours: estimatedHours,
      lessons: lessons,
    );
  }

  /// Creates a copy of this category with the given fields replaced by the new values.
  CourseCategory copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    double? rating,
    int? enrolledStudents,
    String? instructor,
    String? instructorImage,
    String? category,
    String? duration,
    String? level,
    bool? isPopular,
    int? courseCount,
    List<String>? skills,
    DateTime? lastUpdated,
    List<String>? prerequisites,
    List<String>? tags,
    int? estimatedHours,
    List<Lesson>? lessons,
  }) {
    return CourseCategory(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      enrolledStudents: enrolledStudents ?? this.enrolledStudents,
      instructor: instructor ?? this.instructor,
      instructorImage: instructorImage ?? this.instructorImage,
      category: category ?? this.category,
      duration: duration ?? this.duration,
      level: level ?? this.level,
      isPopular: isPopular ?? this.isPopular,
      courseCount: courseCount ?? this.courseCount,
      skills: skills ?? this.skills,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      prerequisites: prerequisites ?? this.prerequisites,
      tags: tags ?? this.tags,
      estimatedHours: estimatedHours ?? this.estimatedHours,
      lessons: lessons ?? this.lessons,
    );
  }

  /// Creates a CourseCategory from JSON data
  factory CourseCategory.fromJson(Map<String, dynamic> json) {
    return CourseCategory(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      enrolledStudents: (json['enrolledStudents'] as num?)?.toInt() ?? 0,
      instructor: json['instructor'] as String? ?? 'Instructor',
      instructorImage: json['instructorImage'] as String? ?? '',
      category: json['category'] as String? ?? '',
      duration: json['duration'] as String? ?? 'Self-paced',
      level: json['level'] as String? ?? 'Beginner',
      isPopular: json['isPopular'] as bool? ?? false,
      courseCount: (json['courseCount'] as num?)?.toInt() ?? 0,
      skills: List<String>.from(json['skills'] as List<dynamic>? ?? []),
      lastUpdated: json['lastUpdated'] != null 
          ? DateTime.parse(json['lastUpdated'] as String) 
          : null,
      prerequisites: List<String>.from(json['prerequisites'] as List<dynamic>? ?? []),
      tags: List<String>.from(json['tags'] as List<dynamic>? ?? []),
      estimatedHours: (json['estimatedHours'] as num?)?.toInt() ?? 0,
      lessons: List<Lesson>.from(json['lessons'] as List<dynamic>? ?? []).map((lesson) => Lesson.fromJson(lesson as Map<String, dynamic>)).toList(),
    );
  }

  /// Converts this category to a JSON map
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'imageUrl': imageUrl,
        'rating': rating,
        'enrolledStudents': enrolledStudents,
        'instructor': instructor,
        'instructorImage': instructorImage,
        'category': category,
        'duration': duration,
        'level': level,
        'isPopular': isPopular,
        'courseCount': courseCount,
        'skills': skills,
        'lastUpdated': lastUpdated.toIso8601String(),
        'prerequisites': prerequisites,
        'tags': tags,
        'estimatedHours': estimatedHours,
        'lessons': lessons.map((lesson) => lesson.toJson()).toList(),
      };

  /// Returns a string representation of the category
  @override
  String toString() => 'CourseCategory(id: $id, title: $title, rating: $rating)';

  /// Checks if this category is equal to another object
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CourseCategory && 
           other.id == id &&
           other.lastUpdated == lastUpdated;
  }

  /// Returns a hash code for this category
  @override
  int get hashCode => id.hashCode ^ lastUpdated.hashCode;

  // API Integration Methods
  
  /// Fetches a list of categories from the API
  static Future<List<CourseCategory>> fetchCategories({
    required String apiUrl,
    String? authToken,
  }) async {
    try {
      final headers = {
        'Content-Type': 'application/json',
        if (authToken != null) 'Authorization': 'Bearer $authToken',
      };

      final response = await http.get(
        Uri.parse('$apiUrl/categories'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data
            .map((json) => CourseCategory.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to fetch categories: $e');
    }
  }

  /// Fetches a single category by ID from the API
  static Future<CourseCategory> fetchCategory({
    required String apiUrl,
    required String categoryId,
    String? authToken,
  }) async {
    try {
      final headers = {
        'Content-Type': 'application/json',
        if (authToken != null) 'Authorization': 'Bearer $authToken',
      };

      final response = await http.get(
        Uri.parse('$apiUrl/categories/$categoryId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return CourseCategory.fromJson(
          jsonDecode(response.body) as Map<String, dynamic>,
        );
      } else {
        throw Exception('Failed to load category: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to fetch category: $e');
    }
  }

  /// Saves this category to the API (create or update)
  Future<CourseCategory> save({
    required String apiUrl,
    required String authToken,
  }) async {
    try {
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $authToken',
      };

      final url = id.isEmpty 
          ? Uri.parse('$apiUrl/categories')
          : Uri.parse('$apiUrl/categories/$id');

      final response = id.isEmpty
          ? await http.post(
              url,
              headers: headers,
              body: jsonEncode(toJson()..remove('id')),
            )
          : await http.put(
              url,
              headers: headers,
              body: jsonEncode(toJson()),
            );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return CourseCategory.fromJson(
          jsonDecode(response.body) as Map<String, dynamic>,
        );
      } else {
        throw Exception('Failed to save category: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to save category: $e');
    }
  }

  /// Deletes this category from the API
  Future<bool> delete({
    required String apiUrl,
    required String authToken,
  }) async {
    try {
      final response = await http.delete(
        Uri.parse('$apiUrl/categories/$id'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $authToken',
        },
      );

      return response.statusCode >= 200 && response.statusCode < 300;
    } catch (e) {
      throw Exception('Failed to delete category: $e');
    }
  }

  // Helper Methods
  
  /// Returns a formatted string of the student count (e.g., "1.2K")
  String get formattedStudentCount {
    if (enrolledStudents >= 1000000) {
      return '${(enrolledStudents / 1000000).toStringAsFixed(1)}M';
    } else if (enrolledStudents >= 1000) {
      return '${(enrolledStudents / 1000).toStringAsFixed(1)}K';
    }
    return enrolledStudents.toString();
  }

  /// Returns a formatted string of the enrolled students (e.g., "1.2K")
  String get formattedEnrolledStudents {
    if (enrolledStudents >= 1000000) {
      return '${(enrolledStudents / 1000000).toStringAsFixed(1)}M';
    } else if (enrolledStudents >= 1000) {
      return '${(enrolledStudents / 1000).toStringAsFixed(1)}K';
    }
    return enrolledStudents.toString();
  }

  /// Returns a color based on the difficulty level
  Color get levelColor {
    switch (level.toLowerCase()) {
      case 'beginner':
        return Colors.green;
      case 'intermediate':
        return Colors.orange;
      case 'advanced':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }

  /// Returns a list of related categories (for demo purposes)
  static List<CourseCategory> getRelatedCategories(CourseCategory category) {
    // In a real app, this would come from an API
    return [
      category.copyWith(
        id: '${category.id}_1',
        title: 'Advanced ${category.title.split(' ').sublist(1).join(' ')}',
        level: 'Advanced',
      ),
      category.copyWith(
        id: '${category.id}_2',
        title: '${category.title} Specialization',
        description: 'Master ${category.title.toLowerCase()} with this comprehensive specialization',
        courseCount: category.courseCount + 2,
      ),
    ];
  }
}
