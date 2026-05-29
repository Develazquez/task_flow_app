import 'dart:convert';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/http/http_client.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';
import '../models/auth_response.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponse> login(LoginRequest request);
  Future<AuthResponse> register(RegisterRequest request);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final HttpClient client;

  AuthRemoteDataSourceImpl(this.client);

  @override
  Future<AuthResponse> login(LoginRequest request) async {
    final response = await client.post(
      Uri.parse('$baseUrl/login'),
      body: request.toJson(),
    );
    return AuthResponse.fromJson(jsonDecode(response.body));
  }

  @override
  Future<AuthResponse> register(RegisterRequest request) async {
    final response = await client.post(
      Uri.parse('$baseUrl/register'),
      body: request.toJson(),
    );
    return AuthResponse.fromJson(jsonDecode(response.body));
  }
}
