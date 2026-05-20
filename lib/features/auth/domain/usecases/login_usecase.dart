import '../models/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<UserEntity?> call(String username, String password) {
    return _repository.login(username.trim(), password.trim());
  }
}
