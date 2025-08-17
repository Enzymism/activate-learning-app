class Lesson {
  final String id;
  final String title;
  final String description;
  final String type; // video, article, quiz
  final String? contentUrl;
  final String? thumbnailUrl;
  final Duration duration;
  final double? progress;
  final bool isLocked;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    this.contentUrl,
    this.thumbnailUrl,
    required this.duration,
    this.progress,
    this.isLocked = false,
    this.isCompleted = false,
    required this.createdAt,
    this.updatedAt,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      type: json['type'],
      contentUrl: json['contentUrl'],
      thumbnailUrl: json['thumbnailUrl'],
      duration: Duration(minutes: json['duration'] ?? 0),
      progress: json['progress']?.toDouble(),
      isLocked: json['isLocked'] ?? false,
      isCompleted: json['isCompleted'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type,
      'contentUrl': contentUrl,
      'thumbnailUrl': thumbnailUrl,
      'duration': duration.inMinutes,
      'progress': progress,
      'isLocked': isLocked,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Lesson copyWith({
    String? id,
    String? title,
    String? description,
    String? type,
    String? contentUrl,
    String? thumbnailUrl,
    Duration? duration,
    double? progress,
    bool? isLocked,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Lesson(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      contentUrl: contentUrl ?? this.contentUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      duration: duration ?? this.duration,
      progress: progress ?? this.progress,
      isLocked: isLocked ?? this.isLocked,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    return '${hours > 0 ? '$hours hr ' : ''}${minutes} min';
  }

  bool get hasProgress => progress != null && progress! > 0;

  bool get isVideo => type == 'video';

  bool get isArticle => type == 'article';

  bool get isQuiz => type == 'quiz';
}
