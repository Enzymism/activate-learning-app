class NotificationType {
  final String id;
  final String title;
  final String description;

  const NotificationType({
    required this.id,
    required this.title,
    required this.description,
  });

  static const courseUpdate = NotificationType(
    id: 'course_update',
    title: 'Course Update',
    description: 'New content or updates available for your courses',
  );

  static const quizResult = NotificationType(
    id: 'quiz_result',
    title: 'Quiz Result',
    description: 'Your quiz results are ready',
  );

  static const courseCompletion = NotificationType(
    id: 'course_completion',
    title: 'Course Completion',
    description: 'Congratulations on completing a course!',
  );

  static const newContent = NotificationType(
    id: 'new_content',
    title: 'New Content',
    description: 'New courses or content available',
  );

  static const certificate = NotificationType(
    id: 'certificate',
    title: 'Certificate',
    description: 'Your certificate is ready',
  );
}

class AppNotification {
  final String id;
  final String userId;
  final String title;
  final String message;
  final String type;
  final String? courseId;
  final String? lessonId;
  final String? quizId;
  final bool isRead;
  final DateTime createdAt;
  final DateTime? readAt;

  AppNotification({
    required this.id,
    required this.userId,
    required this.title,
    required this.message,
    required this.type,
    this.courseId,
    this.lessonId,
    this.quizId,
    this.isRead = false,
    required this.createdAt,
    this.readAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'],
      userId: json['userId'],
      title: json['title'],
      message: json['message'],
      type: json['type'],
      courseId: json['courseId'],
      lessonId: json['lessonId'],
      quizId: json['quizId'],
      isRead: json['isRead'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
      readAt: json['readAt'] != null ? DateTime.parse(json['readAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'message': message,
      'type': type,
      'courseId': courseId,
      'lessonId': lessonId,
      'quizId': quizId,
      'isRead': isRead,
      'createdAt': createdAt.toIso8601String(),
      'readAt': readAt?.toIso8601String(),
    };
  }

  AppNotification copyWith({
    String? id,
    String? userId,
    String? title,
    String? message,
    String? type,
    String? courseId,
    String? lessonId,
    String? quizId,
    bool? isRead,
    DateTime? createdAt,
    DateTime? readAt,
  }) {
    return AppNotification(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      courseId: courseId ?? this.courseId,
      lessonId: lessonId ?? this.lessonId,
      quizId: quizId ?? this.quizId,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      readAt: readAt ?? this.readAt,
    );
  }

  bool get isCourseUpdate => type == NotificationType.courseUpdate.id;

  bool get isQuizResult => type == NotificationType.quizResult.id;

  bool get isCourseCompletion => type == NotificationType.courseCompletion.id;

  bool get isNewContent => type == NotificationType.newContent.id;

  bool get isCertificate => type == NotificationType.certificate.id;
}
