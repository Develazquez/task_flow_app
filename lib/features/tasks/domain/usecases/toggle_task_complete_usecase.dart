import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class ToggleTaskCompleteUseCase {
  final TaskRepository repository;

  ToggleTaskCompleteUseCase(this.repository);

  Future<TaskEntity> call(int id) {
    return repository.toggleTaskComplete(id);
  }
}
