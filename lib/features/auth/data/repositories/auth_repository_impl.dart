import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';
import '../mappers/auth_mapper.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  @override
  Future<UserEntity> login(String email, String password) async {
    final request = LoginRequest(email: email, password: password);
    final response = await remoteDataSource.login(request);
    await tokenStorage.saveToken(response.token);
    // Asumiendo que el login no devuelve el usuario completo en algunos backends, 
    // pero según el prompt /register lo hace. Si login no lo hace, se puede manejar.
    // Usaremos un dummy si es nulo, o el provisto por la API.
    if (response.user != null) {
      return AuthMapper.dtoToEntity(response.user!);
    }
    return UserEntity(id: 0, name: 'User', email: email, createdAt: DateTime.now());
  }

  @override
  Future<UserEntity> register(String name, String email, String password) async {
    final request = RegisterRequest(name: name, email: email, password: password);
    final response = await remoteDataSource.register(request);
    await tokenStorage.saveToken(response.token);
    return AuthMapper.dtoToEntity(response.user!);
  }

  @override
  Future<void> logout() async {
    await tokenStorage.deleteToken();
  }

  @override
  Future<bool> hasValidToken() async {
    final token = await tokenStorage.getToken();
    return token != null && token.isNotEmpty;
  }
}
