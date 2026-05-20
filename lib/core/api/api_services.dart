import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../features/auth/data/models/login_model.dart';
import 'api_constant.dart';
import 'home_response_model.dart';

part 'api_services.g.dart';

@RestApi(baseUrl: ApiConstant.baseUrl)
abstract class ApiServices {
  factory ApiServices(Dio dio, {String? baseUrl}) = _ApiServices;

  @POST(ApiConstant.authLogin)
  Future<LoginResponse> login(@Body() Map<String, dynamic> body);

  @POST(ApiConstant.authSignup)
  Future<LoginResponse> signup(@Body() Map<String, dynamic> body);

  @GET(ApiConstant.userProfile)
  Future<LoginResponse> getUserProfile();

  @PUT(ApiConstant.updateProfile)
  Future<LoginResponse> updateUserProfile(@Body() Map<String, dynamic> body);

  @GET(ApiConstant.getHome)
  Future<HomeResponse> getHome();
}
