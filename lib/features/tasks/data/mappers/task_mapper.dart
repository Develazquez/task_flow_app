import '../../domain/entities/task_entity.dart';
import '../models/task_dto.dart';

class TaskMapper {
  TaskMapper._();

  static TaskEntity dtoToEntity(TaskDto dto) {
    return TaskEntity(
      id: dto.id,
      userId: dto.userId,
      projectId: dto.projectId,
      title: dto.title,
      description: dto.description,
      completed: dto.completed,
      createdAt: DateTime.parse(dto.createdAt),
      updatedAt: DateTime.parse(dto.updatedAt),
    );
  }
}
