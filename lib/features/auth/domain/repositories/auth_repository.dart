import '../models/user_entity.dart';

abstract class AuthRepository {
  /// Returns [UserEntity] if credentials match, null otherwise.
  Future<UserEntity?> login(String username, String password);
}
