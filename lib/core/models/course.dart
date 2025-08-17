import 'package:activate_learning_app/core/models/module.dart';
import 'package:activate_learning_app/core/models/user.dart';

// Add Duration import for the duration field
import 'dart:core';

class Course {
  final String id;
  final String title;
  final String description;
  final String category;
  final String instructorId;
  final String? instructorName;
  final String? instructorAvatar;
  final String? coverImageUrl;
  final double rating;
  final int studentCount;
  final int lessonCount;
  final Duration duration;
  final List<String> tags;
  final bool isFree;
  final double price;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isEnrolled;
  final double? progress;
  final List<Module> modules;
  final User creator;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.instructorId,
    this.instructorName,
    this.instructorAvatar,
    this.coverImageUrl,
    this.rating = 0.0,
    this.studentCount = 0,
    this.lessonCount = 0,
    required this.duration,
    this.tags = const [],
    this.isFree = false,
    this.price = 0.0,
    required this.createdAt,
    this.updatedAt,
    this.isEnrolled = false,
    this.progress,
    required this.modules,
    required this.creator,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      instructorId: json['instructorId'],
      instructorName: json['instructorName'],
      instructorAvatar: json['instructorAvatar'],
      coverImageUrl: json['coverImageUrl'],
      rating: (json['rating'] ?? 0.0).toDouble(),
      studentCount: json['studentCount'] ?? 0,
      lessonCount: json['lessonCount'] ?? 0,
      duration: Duration(minutes: json['duration'] ?? 0),
      tags: List<String>.from(json['tags'] ?? []),
      isFree: json['isFree'] ?? false,
      price: (json['price'] ?? 0.0).toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      isEnrolled: json['isEnrolled'] ?? false,
      progress: json['progress']?.toDouble(),
      modules: (json['modules'] as List)
          .map((m) => Module.fromJson(m))
          .toList(),
      creator: User.fromJson(json['creator']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'instructorId': instructorId,
      'instructorName': instructorName,
      'instructorAvatar': instructorAvatar,
      'coverImageUrl': coverImageUrl,
      'rating': rating,
      'studentCount': studentCount,
      'lessonCount': lessonCount,
      'duration': duration.inMinutes,
      'tags': tags,
      'isFree': isFree,
      'price': price,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isEnrolled': isEnrolled,
      'progress': progress,
      'modules': modules.map((m) => m.toJson()).toList(),
      'creator': creator.toJson(),
    };
  }

  Course copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? instructorId,
    String? instructorName,
    String? instructorAvatar,
    String? coverImageUrl,
    double? rating,
    int? studentCount,
    int? lessonCount,
    Duration? duration,
    List<String>? tags,
    bool? isFree,
    double? price,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isEnrolled,
    double? progress,
    List<Module>? modules,
    User? creator,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      instructorId: instructorId ?? this.instructorId,
      instructorName: instructorName ?? this.instructorName,
      instructorAvatar: instructorAvatar ?? this.instructorAvatar,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      rating: rating ?? this.rating,
      studentCount: studentCount ?? this.studentCount,
      lessonCount: lessonCount ?? this.lessonCount,
      duration: duration ?? this.duration,
      tags: tags ?? this.tags,
      isFree: isFree ?? this.isFree,
      price: price ?? this.price,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isEnrolled: isEnrolled ?? this.isEnrolled,
      progress: progress ?? this.progress,
      modules: modules ?? this.modules,
      creator: creator ?? this.creator,
    );
  }

  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return '${hours > 0 ? '$hours hr ' : ''}${minutes} min';
  }

  bool get hasProgress => progress != null && progress! > 0;

  bool get isCompleted => progress != null && progress! >= 100;

  double get totalProgress {
    if (modules.isEmpty) return 0.0;
    return modules
        .map((module) => module.progress ?? 0.0)
        .reduce((a, b) => a + b) /
        modules.length;
  }
}