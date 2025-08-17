import 'package:activate_learning_app/core/models/lesson.dart';

class Module {
  final String id;
  final String title;
  final String description;
  final String? thumbnailUrl;
  final List<Lesson> lessons;
  final Duration duration;
  final int lessonCount;
  final double? progress;

  Module({
    required this.id,
    required this.title,
    required this.description,
    this.thumbnailUrl,
    required this.lessons,
    required this.duration,
    required this.lessonCount,
    this.progress,
  });

  factory Module.fromJson(Map<String, dynamic> json) {
    return Module(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      thumbnailUrl: json['thumbnailUrl'],
      lessons: (json['lessons'] as List)
          .map((l) => Lesson.fromJson(l))
          .toList(),
      duration: Duration(minutes: json['duration'] ?? 0),
      lessonCount: json['lessonCount'] ?? 0,
      progress: json['progress']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'lessons': lessons.map((l) => l.toJson()).toList(),
      'duration': duration.inMinutes,
      'lessonCount': lessonCount,
      'progress': progress,
    };
  }

  Module copyWith({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    List<Lesson>? lessons,
    Duration? duration,
    int? lessonCount,
    double? progress,
  }) {
    return Module(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      lessons: lessons ?? this.lessons,
      duration: duration ?? this.duration,
      lessonCount: lessonCount ?? this.lessonCount,
      progress: progress ?? this.progress,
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
    if (lessons.isEmpty) return 0.0;
    return lessons
        .map((lesson) => lesson.progress ?? 0.0)
        .reduce((a, b) => a + b) /
        lessons.length;
  }
}
