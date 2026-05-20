import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'api_constant.dart';

class DioFactory {
  static Dio createDio() {
    final dio = Dio();

    dio.options.baseUrl = ApiConstant.baseUrl;
    dio.options.connectTimeout = Duration(
      seconds: ApiConstant.connectTimeoutSeconds,
    );
    dio.options.receiveTimeout = Duration(
      seconds: ApiConstant.receiveTimeoutSeconds,
    );

    // Add interceptors
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
    );

    return dio;
  }
}
