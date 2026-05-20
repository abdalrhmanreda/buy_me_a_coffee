import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/signup_model.dart';
import '../data/repos/auth_repo.dart';
import 'signup_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(AuthRepo authRepo) : super(const SignUpInitial());

  Future<void> signUp(String name, String email, String password) async {
    emit(const SignUpLoading());

    // Artificial premium delay for beautiful progress feedback
    await Future.delayed(const Duration(milliseconds: 1200));

    emit(SignUpSuccess(SignUpResponse(
      token: 'mock_signup_token_abc123',
      userId: 'user_alex_reda_new',
      email: email,
      name: name,
    )));
  }
}
