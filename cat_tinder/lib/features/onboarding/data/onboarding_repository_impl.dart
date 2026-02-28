import 'package:shared_preferences/shared_preferences.dart';
import '../domain/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final SharedPreferences _sharedPreferences;
  static const String _keyOnboardingCompleted = 'onboarding_completed';

  OnboardingRepositoryImpl(this._sharedPreferences);

  @override
  bool isOnboardingCompleted() {
    return _sharedPreferences.getBool(_keyOnboardingCompleted) ?? false;
  }

  @override
  Future<void> setOnboardingCompleted() async {
    await _sharedPreferences.setBool(_keyOnboardingCompleted, true);
  }
}