class TaskDto {
  final int id;
  final int userId;
  final int? projectId;
  final String title;
  final String description;
  final bool completed;
  final String createdAt;
  final String updatedAt;

  TaskDto({
    required this.id,
    required this.userId,
    this.projectId,
    required this.title,
    required this.description,
    required this.completed,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskDto.fromJson(Map<String, dynamic> json) {
    return TaskDto(
      id: json['id'],
      userId: json['user_id'],
      projectId: json['project_id'],
      title: json['title'],
      description: json['description'],
      completed: json['completed'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'project_id': projectId,
      'completed': completed,
    };
  }
}
