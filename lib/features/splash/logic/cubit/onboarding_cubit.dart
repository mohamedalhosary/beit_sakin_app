import 'package:flutter_bloc/flutter_bloc.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState(currentPage: 0));

  void changePage(int index) {
    emit(state.copyWith(currentPage: index));
  }

  void nextPage(int totalPages) {
    if (state.currentPage < totalPages - 1) {
      emit(state.copyWith(currentPage: state.currentPage + 1));
    }
  }

  void skip(int totalPages) {
    emit(state.copyWith(currentPage: totalPages - 1));
  }
}
