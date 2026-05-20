import '../models/user_profile.dart';

abstract class UserRepository {
  Future<UserProfile?> getCurrentUser();
}
