import 'package:dartz/dartz.dart';
import '../../../../core/api/api_error_model.dart';
import '../../../../core/api/api_services.dart';
import '../models/login_model.dart';
import '../models/signup_model.dart';

abstract class AuthRepo {
  Future<Either<ApiErrorModel, LoginResponse>> login(LoginRequest request);
  Future<Either<ApiErrorModel, SignUpResponse>> signUp(SignUpRequest request);
}

class AuthRepoImpl implements AuthRepo {
  final ApiServices _api;

  AuthRepoImpl(this._api);

  @override
  Future<Either<ApiErrorModel, LoginResponse>> login(
    LoginRequest request,
  ) async {
    try {
      final response = await _api.login(request.toJson());
      return Right(response);
    } catch (e) {
      return Left(ApiErrorModel.fromException(e));
    }
  }

  @override
  Future<Either<ApiErrorModel, SignUpResponse>> signUp(
    SignUpRequest request,
  ) async {
    try {
      final response = await _api.signup(request.toJson());
      return Right(
        SignUpResponse(
          token: response.token,
          userId: response.userId,
          email: response.email,
          name: response.name,
        ),
      );
    } catch (e) {
      return Left(ApiErrorModel.fromException(e));
    }
  }
}
