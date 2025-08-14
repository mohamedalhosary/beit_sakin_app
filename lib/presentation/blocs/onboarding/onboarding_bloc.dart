import 'package:flutter_bloc/flutter_bloc.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

import 'package:shared_preferences/shared_preferences.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc() : super(OnboardingState(currentPage: 0)) {
    on<PageChangedEvent>((event, emit) {
      emit(state.copyWith(currentPage: event.pageIndex));
    });

    on<SkipEvent>((event, emit) async {
      await _completeOnboarding();
    });

    on<NextPageEvent>((event, emit) {
      emit(state.copyWith(currentPage: state.currentPage + 1));
    });

    on<CompleteOnboardingEvent>((event, emit) async {
      await _completeOnboarding();
    });
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstTime', false);
    await prefs.setBool('isLoggedIn', false);
  }
}
