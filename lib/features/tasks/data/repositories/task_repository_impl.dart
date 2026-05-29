import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_data_source.dart';
import '../mappers/task_mapper.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<TaskEntity>> getTasks({int? projectId}) async {
    final dtos = await remoteDataSource.getTasks(projectId: projectId);
    return dtos.map(TaskMapper.dtoToEntity).toList();
  }

  @override
  Future<TaskEntity> createTask(String title, String description, {int? projectId}) async {
    final body = {
      'title': title,
      'description': description,
      if (projectId != null) 'project_id': projectId,
    };
    final dto = await remoteDataSource.createTask(body);
    return TaskMapper.dtoToEntity(dto);
  }

  @override
  Future<TaskEntity> updateTask(int id, String title, String description, bool completed, {int? projectId}) async {
    final body = {
      'title': title,
      'description': description,
      'completed': completed,
      if (projectId != null) 'project_id': projectId,
    };
    final dto = await remoteDataSource.updateTask(id, body);
    return TaskMapper.dtoToEntity(dto);
  }

  @override
  Future<void> deleteTask(int id) async {
    await remoteDataSource.deleteTask(id);
  }

  @override
  Future<TaskEntity> toggleTaskComplete(int id) async {
    final dto = await remoteDataSource.toggleTaskComplete(id);
    return TaskMapper.dtoToEntity(dto);
  }
}
