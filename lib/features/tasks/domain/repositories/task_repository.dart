import '../entities/task_entity.dart';

abstract class TaskRepository {
  Future<List<TaskEntity>> getTasks({int? projectId});
  Future<TaskEntity> createTask(String title, String description, {int? projectId});
  Future<TaskEntity> updateTask(int id, String title, String description, bool completed, {int? projectId});
  Future<void> deleteTask(int id);
  Future<TaskEntity> toggleTaskComplete(int id);
}
