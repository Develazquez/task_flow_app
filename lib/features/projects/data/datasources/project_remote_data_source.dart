import 'dart:convert';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/http/http_client.dart';
import '../models/project_dto.dart';

abstract class ProjectRemoteDataSource {
  Future<List<ProjectDto>> getProjects();
  Future<ProjectDto> createProject(Map<String, dynamic> body);
  Future<ProjectDto> updateProject(int id, Map<String, dynamic> body);
  Future<void> deleteProject(int id);
}

class ProjectRemoteDataSourceImpl implements ProjectRemoteDataSource {
  final HttpClient client;

  ProjectRemoteDataSourceImpl(this.client);

  @override
  Future<List<ProjectDto>> getProjects() async {
    final response = await client.get(Uri.parse('$baseUrl/projects'));
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((e) => ProjectDto.fromJson(e)).toList();
  }

  @override
  Future<ProjectDto> createProject(Map<String, dynamic> body) async {
    final response = await client.post(Uri.parse('$baseUrl/projects'), body: body);
    return ProjectDto.fromJson(jsonDecode(response.body));
  }

  @override
  Future<ProjectDto> updateProject(int id, Map<String, dynamic> body) async {
    final response = await client.put(Uri.parse('$baseUrl/projects/$id'), body: body);
    return ProjectDto.fromJson(jsonDecode(response.body));
  }

  @override
  Future<void> deleteProject(int id) async {
    await client.delete(Uri.parse('$baseUrl/projects/$id'));
  }
}
