import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/di.dart';
import 'features/onboarding/presentation/onboarding_screen.dart';
import 'features/auth/presentation/auth_screen.dart';
import 'features/home/presentation/home_screen.dart';
import 'features/onboarding/domain/onboarding_repository.dart';
import 'features/auth/domain/auth_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      initialLocation: '/',
      redirect: (context, state) async {
        final onboardingRepo = getIt<OnboardingRepository>();
        final authRepo = getIt<AuthRepository>();

        final isOnboardingCompleted = onboardingRepo.isOnboardingCompleted();
        final isLoggedIn = await authRepo.isLoggedIn();

        // If onboarding is not completed, go to onboarding
        if (!isOnboardingCompleted) {
          return '/onboarding';
        }

        // If not logged in, go to auth
        if (!isLoggedIn) {
          return '/auth';
        }

        // If logged in and trying to access auth or onboarding, go to home
        if (state.uri.toString() == '/auth' || state.uri.toString() == '/onboarding') {
          return '/home';
        }
        
        // If root path, redirect based on state
        if (state.uri.toString() == '/') {
             return '/home';
        }

        return null;
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const SizedBox.shrink(), // Redirect handles this
        ),
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/auth',
          builder: (context, state) => const AuthScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Cat Tinder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}
