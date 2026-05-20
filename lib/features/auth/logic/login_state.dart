import 'package:buy_me_a_coffee/features/auth/data/models/login_model.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/api/api_error_model.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {
  const LoginInitial();
}

class LoginLoading extends LoginState {
  const LoginLoading();
}

class LoginSuccess extends LoginState {
  final LoginResponse response;

  const LoginSuccess(this.response);

  @override
  List<Object?> get props => [response];
}

class LoginError extends LoginState {
  final ApiErrorModel error;

  const LoginError(this.error);

  @override
  List<Object?> get props => [error];
}
