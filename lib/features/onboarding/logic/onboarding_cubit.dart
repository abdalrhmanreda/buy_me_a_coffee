import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/onboarding_model.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingInitial());

  int _currentPage = 0;

  void initialize() {
    _currentPage = 0;
    emit(
      OnboardingLoaded(
        currentPage: _currentPage,
        totalPages: OnboardingModel.pages.length,
      ),
    );
  }

  void nextPage() {
    if (_currentPage < OnboardingModel.pages.length - 1) {
      _currentPage++;
      emit(
        OnboardingLoaded(
          currentPage: _currentPage,
          totalPages: OnboardingModel.pages.length,
        ),
      );
    } else {
      completeOnboarding();
    }
  }

  void previousPage() {
    if (_currentPage > 0) {
      _currentPage--;
      emit(
        OnboardingLoaded(
          currentPage: _currentPage,
          totalPages: OnboardingModel.pages.length,
        ),
      );
    }
  }

  void goToPage(int page) {
    if (page >= 0 && page < OnboardingModel.pages.length) {
      _currentPage = page;
      emit(
        OnboardingLoaded(
          currentPage: _currentPage,
          totalPages: OnboardingModel.pages.length,
        ),
      );
    }
  }

  void completeOnboarding() {
    emit(const OnboardingCompleted());
  }

  void skipOnboarding() {
    emit(const OnboardingCompleted());
  }
}
