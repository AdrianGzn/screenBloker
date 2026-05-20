import 'package:flutter/foundation.dart';
import '../domain/models/user_entity.dart';
import '../domain/usecases/login_usecase.dart';

enum LoginStatus { idle, loading, success, error }

class LoginViewModel extends ChangeNotifier {
  final LoginUseCase _loginUseCase;

  LoginViewModel(this._loginUseCase);

  LoginStatus _status = LoginStatus.idle;
  LoginStatus get status => _status;

  UserEntity? _user;
  UserEntity? get user => _user;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Future<void> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      _errorMessage = 'Por favor completa todos los campos.';
      _status = LoginStatus.error;
      notifyListeners();
      return;
    }

    _status = LoginStatus.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      final result = await _loginUseCase(username, password);
      if (result != null) {
        _user = result;
        _status = LoginStatus.success;
      } else {
        _errorMessage = 'Usuario o contraseña incorrectos.';
        _status = LoginStatus.error;
      }
    } catch (_) {
      _errorMessage = 'Error al leer los datos. Intenta de nuevo.';
      _status = LoginStatus.error;
    }

    notifyListeners();
  }

  void resetError() {
    if (_status == LoginStatus.error) {
      _status = LoginStatus.idle;
      notifyListeners();
    }
  }
}
