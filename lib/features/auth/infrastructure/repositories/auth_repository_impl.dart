import '../../domain/models/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/local_auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final LocalAuthDatasource _datasource;

  AuthRepositoryImpl(this._datasource);

  @override
  Future<UserEntity?> login(String username, String password) async {
    final data = await _datasource.loadUserData();

    final storedUsername = data['username'] ?? '';
    final storedPassword = data['password'] ?? '';
    final nombre = data['nombre'] ?? username;

    if (username == storedUsername && password == storedPassword) {
      return UserEntity(username: username, nombre: nombre);
    }
    return null;
  }
}
