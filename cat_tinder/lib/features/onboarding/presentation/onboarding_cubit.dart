import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/onboarding_repository.dart';

class OnboardingCubit extends Cubit<void> {
  final OnboardingRepository _onboardingRepository;

  OnboardingCubit(this._onboardingRepository) : super(null);

  Future<void> completeOnboarding() async {
    await _onboardingRepository.setOnboardingCompleted();
  }
}