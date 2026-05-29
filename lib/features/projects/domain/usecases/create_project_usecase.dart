import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class CreateProjectUseCase {
  final ProjectRepository repository;

  CreateProjectUseCase(this.repository);

  Future<ProjectEntity> call(String name, String? description) {
    return repository.createProject(name, description);
  }
}
