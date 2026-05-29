import '../../domain/entities/project_entity.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasources/project_remote_data_source.dart';
import '../mappers/project_mapper.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectRemoteDataSource remoteDataSource;

  ProjectRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ProjectEntity>> getProjects() async {
    final dtos = await remoteDataSource.getProjects();
    return dtos.map(ProjectMapper.dtoToEntity).toList();
  }

  @override
  Future<ProjectEntity> createProject(String name, String? description) async {
    final body = {'name': name, 'description': description};
    final dto = await remoteDataSource.createProject(body);
    return ProjectMapper.dtoToEntity(dto);
  }

  @override
  Future<ProjectEntity> updateProject(int id, String name, String? description) async {
    final body = {'name': name, 'description': description};
    final dto = await remoteDataSource.updateProject(id, body);
    return ProjectMapper.dtoToEntity(dto);
  }

  @override
  Future<void> deleteProject(int id) async {
    await remoteDataSource.deleteProject(id);
  }
}
