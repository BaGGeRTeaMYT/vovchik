import 'package:bloc_test/bloc_test.dart';
import 'package:cat_tinder/features/auth/domain/auth_repository.dart';
import 'package:cat_tinder/features/auth/presentation/auth_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  group('AuthCubit', () {
    late AuthRepository authRepository;
    late AuthCubit authCubit;

    setUp(() {
      authRepository = MockAuthRepository();
      authCubit = AuthCubit(authRepository);
    });

    tearDown(() {
      authCubit.close();
    });

    test('initial state is AuthInitial', () {
      expect(authCubit.state, AuthInitial());
    });

    blocTest<AuthCubit, AuthState>(
      'emits [AuthAuthenticated] when checkAuthStatus returns true',
      build: () {
        when(() => authRepository.isLoggedIn()).thenAnswer((_) async => true);
        return authCubit;
      },
      act: (cubit) => cubit.checkAuthStatus(),
      expect: () => [AuthAuthenticated()],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthUnauthenticated] when checkAuthStatus returns false',
      build: () {
        when(() => authRepository.isLoggedIn()).thenAnswer((_) async => false);
        return authCubit;
      },
      act: (cubit) => cubit.checkAuthStatus(),
      expect: () => [AuthUnauthenticated()],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthAuthenticated] when login succeeds',
      build: () {
        when(() => authRepository.login(any(), any()))
            .thenAnswer((_) async => {});
        return authCubit;
      },
      act: (cubit) => cubit.login('test@test.com', 'password'),
      expect: () => [AuthLoading(), AuthAuthenticated()],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthError, AuthUnauthenticated] when login fails',
      build: () {
        when(() => authRepository.login(any(), any()))
            .thenThrow(Exception('Login failed'));
        return authCubit;
      },
      act: (cubit) => cubit.login('test@test.com', 'password'),
      expect: () => [
        AuthLoading(),
        const AuthError('Exception: Login failed'),
        AuthUnauthenticated(),
      ],
    );
  });
}