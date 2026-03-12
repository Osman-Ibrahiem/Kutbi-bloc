import '../../repositories/auth_repository.dart';

class IsLoggedInUseCase {
  final AuthRepository repository;

  IsLoggedInUseCase(this.repository);

  bool call() {
    return repository.isLoggedIn();
  }
}
