import '../../domain/entities/user_entity.dart';
import '../models/auth_response.dart';

class AuthMapper {
  AuthMapper._();

  static UserEntity dtoToEntity(UserDto dto) {
    return UserEntity(
      id: dto.id,
      name: dto.name,
      email: dto.email,
      createdAt: DateTime.parse(dto.createdAt),
    );
  }
}
