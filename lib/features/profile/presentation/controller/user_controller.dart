import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/generated/l10n.dart';
import '../../../../core/services/remote/baas/analytics_service.dart';
import '../../../auth/domain/usecases/login/logout_use_case.dart';
import '../../../auth/domain/usecases/splash/is_logged_in_use_case.dart';
import '../../domain/usecases/profile/delete_account_use_case.dart';
import '../../domain/usecases/profile/get_current_user_use_case.dart';
import '../../domain/usecases/profile/update_profile_use_case.dart';
import '../state/profile_event.dart';
import '../state/profile_state.dart';

class UserController extends Cubit<ProfileState> {
  late final GetCurrentUserUseCase getCurrentUserUseCase;
  late final UpdateProfileUseCase updateProfileUseCase;
  late final IsLoggedInUseCase isLoggedInUseCase;
  late final LogoutUseCase logoutUseCase;
  late final DeleteAccountUseCase deleteAccountUseCase;
  late final AnalyticsService _analytics;

  UserController({
    required this.getCurrentUserUseCase,
    required this.updateProfileUseCase,
    required this.isLoggedInUseCase,
    required this.logoutUseCase,
    required this.deleteAccountUseCase,
    required AnalyticsService analytics,
  }) : super(ProfileState()) {
    _analytics = analytics;

    Future.microtask(() => _getCurrentUser());
  }

  void _getCurrentUser() {
    emit(state.copyWith(isLoadingUser: true));
    try {
      final user = getCurrentUserUseCase();
      emit(state.copyWith(isLoadingUser: false, user: user));
    } catch (e) {
      emit(
        state.copyWith(isLoadingUser: false, user: null, error: e.toString()),
      );
    }
  }

  bool isLoggedIn() => isLoggedInUseCase();

  Future<void> updateUser({String? newName, String? photoUrl}) async {
    emit(state.copyWith(isUpdating: true));
    try {
      final user = await updateProfileUseCase(
        name: newName,
        photoUrl: photoUrl,
      );
      emit(state.copyWith(isUpdating: false, user: user));

      emit(
        state.copyWith(
          event: ShowSnackBar(S.current.profileUpdatedSuccessfully),
        ),
      );
    } catch (e) {
      emit(state.copyWith(isUpdating: false));

      emit(state.copyWith(event: ShowSnackBar(e.toString(), isError: true)));
    }
  }

  Future<bool> logout() async {
    try {
      await _logLogout();
      await logoutUseCase();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> deleteAccount() async {
    emit(state.copyWith(isDeleting: true));

    try {
      await _logDeleteAccount();
      await deleteAccountUseCase();
      emit(state.copyWith(isDeleting: false, user: null));

      emit(
        state.copyWith(
          event: ShowSnackBar(S.current.accountDeletedSuccessfully),
        ),
      );
      emit(state.copyWith(event: NavigateToLogin()));
    } catch (e) {
      emit(state.copyWith(isDeleting: false));

      emit(state.copyWith(event: ShowSnackBar(e.toString(), isError: true)));
    }
  }

  Future<void> _logLogout() async {
    await _analytics.logEvent('logout');
    await _analytics.removeUserId();
  }

  Future<void> _logDeleteAccount() async {
    await _analytics.logEvent('delete_account');
    await _analytics.removeUserId();
  }

  void clearEvent() {
    emit(state.copyWith(event: null));
  }
}
