import 'package:buy_me_a_coffee/core/api/api_constant.dart';
import 'package:buy_me_a_coffee/core/api/api_error_model.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_auth_request.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_auth_response.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_intention_request.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_intention_response.dart';
import 'package:dartz/dartz.dart';

import '../../../core/api/api_services.dart';

class PaymobRepo {
  final ApiServices apiServices;
  PaymobRepo(this.apiServices);

  Future<Either<ApiErrorModel, PaymobAuthResponse>> paymobAuth({
    required PaymobAuthRequest body,
  }) async {
    try {
      final response = await apiServices.paymobAuth(body);
      return Right(response);
    } catch (e) {
      return Left(ApiErrorModel.fromException(e));
    }
  }

  Future<Either<ApiErrorModel, PaymobIntentionResponse>> createIntenetion({
    required PaymobIntentionRequest body,
    String? token,
  }) async {
    try {
      final authToken = token ?? 'Token ${ApiConstant.scretKey}';
      final response = await apiServices.createIntenetion(authToken, body);
      return Right(response);
    } catch (e) {
      return Left(ApiErrorModel.fromException(e));
    }
  }
}
