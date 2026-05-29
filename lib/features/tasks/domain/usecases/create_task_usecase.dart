import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class CreateTaskUseCase {
  final TaskRepository repository;

  CreateTaskUseCase(this.repository);

  Future<TaskEntity> call(String title, String description, {int? projectId}) {
    return repository.createTask(title, description, projectId: projectId);
  }
}
