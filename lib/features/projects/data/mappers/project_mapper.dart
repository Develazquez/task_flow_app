import '../../domain/entities/project_entity.dart';
import '../models/project_dto.dart';

class ProjectMapper {
  ProjectMapper._();

  static ProjectEntity dtoToEntity(ProjectDto dto) {
    return ProjectEntity(
      id: dto.id,
      userId: dto.userId,
      name: dto.name,
      description: dto.description,
      createdAt: DateTime.parse(dto.createdAt),
      updatedAt: DateTime.parse(dto.updatedAt),
    );
  }
}
