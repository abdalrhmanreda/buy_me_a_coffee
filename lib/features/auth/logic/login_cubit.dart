import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/api/api_error_model.dart';
import '../data/models/login_model.dart';
import '../data/repos/auth_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(AuthRepo authRepo) : super(const LoginInitial());

  Future<void> login(String email, String password) async {
    emit(const LoginLoading());

    // Artificial premium delay for beautiful progress feedback
    await Future.delayed(const Duration(milliseconds: 1200));

    if (email == 'abdoreda@gmail.com' && password == '123456') {
      emit(const LoginSuccess(LoginResponse(
        token: 'mock_token_abdoreda123',
        userId: 'user_alex_reda_99',
        email: 'abdoreda@gmail.com',
        name: 'Alex Reda',
      )));
    } else {
      emit(const LoginError(ApiErrorModel(
        message: 'Invalid email or password. Use abdoreda@gmail.com / 123456.',
      )));
    }
  }
}
