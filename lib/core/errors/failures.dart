abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerException extends Failure {
  ServerException(super.message);
}

class AuthException extends Failure {
  AuthException(super.message);
}

class ValidationException extends Failure {
  ValidationException(super.message);
}
