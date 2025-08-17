class CourseProgress {
  final String courseId;
  final String userId;
  final double overallProgress;
  final Map<String, double> moduleProgress;
  final Map<String, double> lessonProgress;
  final DateTime lastUpdated;
  final List<String> completedLessons;
  final List<String> completedQuizzes;
  final int pointsEarned;
  final int totalPoints;

  CourseProgress({
    required this.courseId,
    required this.userId,
    required this.overallProgress,
    required this.moduleProgress,
    required this.lessonProgress,
    required this.lastUpdated,
    required this.completedLessons,
    required this.completedQuizzes,
    required this.pointsEarned,
    required this.totalPoints,
  });

  factory CourseProgress.fromJson(Map<String, dynamic> json) {
    return CourseProgress(
      courseId: json['courseId'],
      userId: json['userId'],
      overallProgress: (json['overallProgress'] ?? 0.0).toDouble(),
      moduleProgress: Map<String, double>.from(
          json['moduleProgress'] ?? {}),
      lessonProgress: Map<String, double>.from(
          json['lessonProgress'] ?? {}),
      lastUpdated: DateTime.parse(json['lastUpdated']),
      completedLessons: List<String>.from(json['completedLessons'] ?? []),
      completedQuizzes: List<String>.from(json['completedQuizzes'] ?? []),
      pointsEarned: json['pointsEarned'] ?? 0,
      totalPoints: json['totalPoints'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'courseId': courseId,
      'userId': userId,
      'overallProgress': overallProgress,
      'moduleProgress': moduleProgress,
      'lessonProgress': lessonProgress,
      'lastUpdated': lastUpdated.toIso8601String(),
      'completedLessons': completedLessons,
      'completedQuizzes': completedQuizzes,
      'pointsEarned': pointsEarned,
      'totalPoints': totalPoints,
    };
  }

  CourseProgress copyWith({
    String? courseId,
    String? userId,
    double? overallProgress,
    Map<String, double>? moduleProgress,
    Map<String, double>? lessonProgress,
    DateTime? lastUpdated,
    List<String>? completedLessons,
    List<String>? completedQuizzes,
    int? pointsEarned,
    int? totalPoints,
  }) {
    return CourseProgress(
      courseId: courseId ?? this.courseId,
      userId: userId ?? this.userId,
      overallProgress: overallProgress ?? this.overallProgress,
      moduleProgress: moduleProgress ?? this.moduleProgress,
      lessonProgress: lessonProgress ?? this.lessonProgress,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      completedLessons: completedLessons ?? this.completedLessons,
      completedQuizzes: completedQuizzes ?? this.completedQuizzes,
      pointsEarned: pointsEarned ?? this.pointsEarned,
      totalPoints: totalPoints ?? this.totalPoints,
    );
  }

  bool get isCompleted => overallProgress >= 100;

  double get completionPercentage => (pointsEarned / totalPoints) * 100;

  int get remainingPoints => totalPoints - pointsEarned;

  bool isModuleCompleted(String moduleId) {
    return moduleProgress[moduleId] == 100.0;
  }

  bool isLessonCompleted(String lessonId) {
    return completedLessons.contains(lessonId);
  }

  bool isQuizCompleted(String quizId) {
    return completedQuizzes.contains(quizId);
  }
}
