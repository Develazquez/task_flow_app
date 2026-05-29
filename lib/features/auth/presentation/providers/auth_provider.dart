import 'package:flutter/foundation.dart';
import '../../../../core/utils/view_state.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/get_current_user_usecase.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  ViewState _state = ViewState.idle;
  String? _errorMessage;
  bool _isAuthenticated = false;

  AuthProvider({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _logoutUseCase = logoutUseCase,
        _getCurrentUserUseCase = getCurrentUserUseCase;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> checkAuthStatus() async {
    _setState(ViewState.loading);
    try {
      _isAuthenticated = await _getCurrentUserUseCase();
      _setState(ViewState.success);
    } catch (e) {
      _setError('Error al verificar sesión');
    }
  }

  Future<bool> login(String email, String password) async {
    _setState(ViewState.loading);
    try {
      await _loginUseCase(email, password);
      _isAuthenticated = true;
      _setState(ViewState.success);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError('Error inesperado');
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    _setState(ViewState.loading);
    try {
      await _registerUseCase(name, email, password);
      _isAuthenticated = true;
      _setState(ViewState.success);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError('Error inesperado');
      return false;
    }
  }

  Future<void> logout() async {
    _setState(ViewState.loading);
    await _logoutUseCase();
    _isAuthenticated = false;
    _setState(ViewState.success);
  }

  void _setState(ViewState state) {
    _state = state;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _state = ViewState.error;
    _errorMessage = message;
    notifyListeners();
  }
}
