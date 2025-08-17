class CourseModel {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final DateTime createdAt;
  final UserModel creator;
  final List<ModuleModel> modules;

  CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.createdAt,
    required this.creator,
    required this.modules,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      thumbnailUrl: json['thumbnailUrl'],
      createdAt: DateTime.parse(json['createdAt']),
      creator: UserModel.fromJson(json['creator']),
      modules: (json['modules'] as List)
          .map((m) => ModuleModel.fromJson(m))
          .toList(),
    );
  }
}
