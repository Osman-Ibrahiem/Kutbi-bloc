import '../../../auth/domain/models/user_model.dart';
import 'profile_event.dart';

class ProfileState {
  final bool isLoadingUser;
  final bool isUpdating;
  final bool isDeleting;

  final UserModel? user;

  final String? error;

  final ProfileEvent? event;

  const ProfileState({
    this.isLoadingUser = false,
    this.isUpdating = false,
    this.isDeleting = false,
    this.user,
    this.error,
    this.event,
  });

  ProfileState copyWith({
    bool? isLoadingUser,
    bool? isUpdating,
    bool? isDeleting,
    UserModel? user,
    String? error,
    ProfileEvent? event,
  }) {
    return ProfileState(
      isLoadingUser: isLoadingUser ?? this.isLoadingUser,
      isUpdating: isUpdating ?? this.isUpdating,
      isDeleting: isDeleting ?? this.isDeleting,
      user: user ?? this.user,
      error: error,
      event: event,
    );
  }
}
