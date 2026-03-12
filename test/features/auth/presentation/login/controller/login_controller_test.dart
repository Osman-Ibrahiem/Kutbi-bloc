import 'package:flutter_test/flutter_test.dart';
import 'package:kutbi/core/services/remote/baas/analytics_service.dart';
import 'package:kutbi/core/utils/api_exception.dart';
import 'package:kutbi/features/auth/domain/models/user_model.dart';
import 'package:kutbi/features/auth/domain/usecases/login/login_use_case.dart';
import 'package:kutbi/features/auth/presentation/login/controller/login_controller.dart';
import 'package:kutbi/features/auth/presentation/login/state/login_state.dart';
import 'package:mocktail/mocktail.dart';

class LoginUseCaseMock extends Mock implements LoginUseCase {}

class AnalyticsServiceMock extends Mock implements AnalyticsService {}

void main() {
  late LoginUseCaseMock useCaseMock;
  late AnalyticsServiceMock analyticsMock;
  late LoginController controller;

  setUp(() {
    useCaseMock = LoginUseCaseMock();
    analyticsMock = AnalyticsServiceMock();
    controller = LoginController(
      loginUseCase: useCaseMock,
      analytics: analyticsMock,
    );

    when(() => analyticsMock.setUserId(any())).thenAnswer((_) async {});
    when(
      () => analyticsMock.logEvent(any(), parameters: any(named: 'parameters')),
    ).thenAnswer((_) async {});
  });

  tearDown(() {
    controller.close();
  });

  group('LoginController', () {
    final testUser = UserModel(id: '1', email: 'test@test.com', name: 'Test');

    test('initial state should be Initial', () {
      expect(controller.state, isA<Initial>());
    });

    test('login should emit Loading then Success on success', () async {
      when(
        () => useCaseMock(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async => testUser);

      final states = <LoginState>[];
      controller.stream.listen(states.add);

      await controller.login(email: 'test@test.com', password: 'password');

      expect(states[0], isA<Loading>());
      expect(states[1], isA<Success>());
      expect((states[1] as Success).user, testUser);
    });

    test('login should emit Loading then Failure on error', () async {
      when(
        () => useCaseMock(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(ApiException(message: 'Error'));

      final states = <LoginState>[];
      controller.stream.listen(states.add);

      await controller.login(email: 'test@test.com', password: 'password');

      expect(states, [isA<Loading>(), isA<Failure>()]);
      expect(
        (states[1] as Failure).message,
        'ApiException: Error (statusCode: null)',
      );
    });
  });
}
