import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../features/auth/data/models/login_model.dart';
import '../../paymob/data/models/paymob_auth_request.dart';
import '../../paymob/data/models/paymob_auth_response.dart';
import '../../paymob/data/models/paymob_intention_request.dart';
import '../../paymob/data/models/paymob_intention_response.dart';
import 'api_constant.dart';

part 'api_services.g.dart';

@RestApi(baseUrl: ApiConstant.baseUrl)
abstract class ApiServices {
  factory ApiServices(Dio dio, {String? baseUrl}) = _ApiServices;

  @POST(ApiConstant.authLogin)
  Future<LoginResponse> login(@Body() Map<String, dynamic> body);

  @POST(ApiConstant.authSignup)
  Future<LoginResponse> signup(@Body() Map<String, dynamic> body);

  @POST(ApiConstant.paymobAuth)
  Future<PaymobAuthResponse> paymobAuth(@Body() PaymobAuthRequest body);

  @POST(ApiConstant.createIntenetion)
  Future<PaymobIntentionResponse> createIntenetion(
    @Header('Authorization') String authorization,
    @Body() PaymobIntentionRequest body,
  );
}
