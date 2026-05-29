import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class UpdateTaskUseCase {
  final TaskRepository repository;

  UpdateTaskUseCase(this.repository);

  Future<TaskEntity> call(int id, String title, String description, bool completed, {int? projectId}) {
    return repository.updateTask(id, title, description, completed, projectId: projectId);
  }
}
