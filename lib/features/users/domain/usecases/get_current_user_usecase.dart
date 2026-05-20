import '../models/user_profile.dart';
import '../repositories/user_repository.dart';

class GetCurrentUserUseCase {
  final UserRepository _repository;

  GetCurrentUserUseCase(this._repository);

  Future<UserProfile?> call() => _repository.getCurrentUser();
}
