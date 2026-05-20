import '../../domain/models/user_profile.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/local_user_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  final LocalUserDatasource _datasource;

  UserRepositoryImpl(this._datasource);

  @override
  Future<UserProfile?> getCurrentUser() async {
    final data = await _datasource.loadUserData();
    final username = data['username'];
    final nombre = data['nombre'];
    if (username == null || nombre == null) return null;
    return UserProfile(username: username, nombre: nombre);
  }
}
