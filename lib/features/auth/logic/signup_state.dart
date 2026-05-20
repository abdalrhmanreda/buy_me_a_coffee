import 'package:buy_me_a_coffee/features/auth/data/models/signup_model.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/api/api_error_model.dart';

abstract class SignUpState extends Equatable {
  const SignUpState();

  @override
  List<Object?> get props => [];
}

class SignUpInitial extends SignUpState {
  const SignUpInitial();
}

class SignUpLoading extends SignUpState {
  const SignUpLoading();
}

class SignUpSuccess extends SignUpState {
  final SignUpResponse response;

  const SignUpSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class SignUpError extends SignUpState {
  final ApiErrorModel error;

  const SignUpError(this.error);

  @override
  List<Object?> get props => [error];
}
