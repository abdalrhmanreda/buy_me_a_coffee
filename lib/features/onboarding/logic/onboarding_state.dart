import 'package:equatable/equatable.dart';

abstract class OnboardingState extends Equatable {
  const OnboardingState();

  @override
  List<Object?> get props => [];
}

class OnboardingInitial extends OnboardingState {
  const OnboardingInitial();
}

class OnboardingLoaded extends OnboardingState {
  final int currentPage;
  final int totalPages;

  const OnboardingLoaded({required this.currentPage, required this.totalPages});

  @override
  List<Object?> get props => [currentPage, totalPages];
}

class OnboardingCompleted extends OnboardingState {
  const OnboardingCompleted();
}
