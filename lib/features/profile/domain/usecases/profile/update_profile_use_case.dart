import '../../../../auth/domain/models/user_model.dart';
import '../../../../auth/domain/repositories/auth_repository.dart';

class UpdateProfileUseCase {
  final AuthRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<UserModel> call({String? name, String? photoUrl}) {
    return repository.updateProfile(name: name, photoUrl: photoUrl);
  }
}
