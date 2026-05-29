import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

class UpdateProjectUseCase {
  final ProjectRepository repository;

  UpdateProjectUseCase(this.repository);

  Future<ProjectEntity> call(int id, String name, String? description) {
    return repository.updateProject(id, name, description);
  }
}
