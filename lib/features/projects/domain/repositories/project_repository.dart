import '../entities/project_entity.dart';

abstract class ProjectRepository {
  Future<List<ProjectEntity>> getProjects();
  Future<ProjectEntity> createProject(String name, String? description);
  Future<ProjectEntity> updateProject(int id, String name, String? description);
  Future<void> deleteProject(int id);
}
