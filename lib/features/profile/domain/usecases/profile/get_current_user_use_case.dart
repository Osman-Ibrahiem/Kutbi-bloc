import '../../../../auth/domain/models/user_model.dart';
import '../../../../auth/domain/repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  final AuthRepository repository;

  GetCurrentUserUseCase(this.repository);

  UserModel call() {
    return repository.getCurrentUser();
  }
}
