import 'dart:convert';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/http/http_client.dart';
import '../models/task_dto.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskDto>> getTasks({int? projectId});
  Future<TaskDto> createTask(Map<String, dynamic> body);
  Future<TaskDto> updateTask(int id, Map<String, dynamic> body);
  Future<void> deleteTask(int id);
  Future<TaskDto> toggleTaskComplete(int id);
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final HttpClient client;

  TaskRemoteDataSourceImpl(this.client);

  @override
  Future<List<TaskDto>> getTasks({int? projectId}) async {
    final query = projectId != null ? '?project_id=$projectId' : '';
    final response = await client.get(Uri.parse('$baseUrl/tasks$query'));
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((e) => TaskDto.fromJson(e)).toList();
  }

  @override
  Future<TaskDto> createTask(Map<String, dynamic> body) async {
    final response = await client.post(Uri.parse('$baseUrl/tasks'), body: body);
    return TaskDto.fromJson(jsonDecode(response.body));
  }

  @override
  Future<TaskDto> updateTask(int id, Map<String, dynamic> body) async {
    final response = await client.put(Uri.parse('$baseUrl/tasks/$id'), body: body);
    return TaskDto.fromJson(jsonDecode(response.body));
  }

  @override
  Future<void> deleteTask(int id) async {
    await client.delete(Uri.parse('$baseUrl/tasks/$id'));
  }

  @override
  Future<TaskDto> toggleTaskComplete(int id) async {
    final response = await client.patch(Uri.parse('$baseUrl/tasks/$id/complete'));
    return TaskDto.fromJson(jsonDecode(response.body));
  }
}
