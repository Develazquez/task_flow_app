class AuthResponse {
  final String token;
  final UserDto? user;

  AuthResponse({required this.token, this.user});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'],
      user: json['user'] != null ? UserDto.fromJson(json['user']) : null,
    );
  }
}

class UserDto {
  final int id;
  final String name;
  final String email;
  final String createdAt;

  UserDto({required this.id, required this.name, required this.email, required this.createdAt});

  factory UserDto.fromJson(Map<String, dynamic> json) {
    return UserDto(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      createdAt: json['created_at'],
    );
  }
}
