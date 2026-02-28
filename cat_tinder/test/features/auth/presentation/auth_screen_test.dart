import 'package:cat_tinder/core/di.dart';
import 'package:cat_tinder/features/auth/domain/auth_repository.dart';
import 'package:cat_tinder/features/auth/presentation/auth_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockAuthRepository;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    // Register the mock repository in GetIt
    if (getIt.isRegistered<AuthRepository>()) {
      getIt.unregister<AuthRepository>();
    }
    getIt.registerSingleton<AuthRepository>(mockAuthRepository);
  });

  tearDown(() {
    getIt.reset();
  });

  testWidgets('AuthScreen shows login form by default', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AuthScreen(),
      ),
    );

    expect(find.text('Вход'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Пароль'), findsOneWidget);
    expect(find.text('Войти'), findsOneWidget);
    expect(find.text('Нет аккаунта? Зарегистрируйтесь'), findsOneWidget);
  });

  testWidgets('AuthScreen switches to registration form', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AuthScreen(),
      ),
    );

    await tester.tap(find.text('Нет аккаунта? Зарегистрируйтесь'));
    await tester.pump();

    expect(find.text('Регистрация'), findsOneWidget);
    expect(find.text('Зарегистрироваться'), findsOneWidget);
    expect(find.text('Уже есть аккаунт? Войдите'), findsOneWidget);
  });

  testWidgets('AuthScreen validates empty fields', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AuthScreen(),
      ),
    );

    await tester.tap(find.text('Войти'));
    await tester.pump();

    expect(find.text('Пожалуйста, введите email'), findsOneWidget);
    expect(find.text('Пожалуйста, введите пароль'), findsOneWidget);
  });
}