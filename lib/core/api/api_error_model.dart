import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

class ApiErrorModel extends Equatable {
  final String message;
  final int? statusCode;
  final String? code;
  final dynamic data;

  const ApiErrorModel({
    required this.message,
    this.statusCode,
    this.code,
    this.data,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) {
    return ApiErrorModel(
      message: json['message'] as String? ?? 'Unknown error occurred',
      statusCode: json['statusCode'] as int?,
      code: json['code'] as String?,
      data: json['data'],
    );
  }

  factory ApiErrorModel.fromException(dynamic exception) {
    String message = exception.toString();
    int? statusCode;
    dynamic responseData;

    if (exception is DioException) {
      statusCode = exception.response?.statusCode;
      responseData = exception.response?.data;
      if (responseData is Map<String, dynamic>) {
        if (responseData.containsKey('detail')) {
          message = responseData['detail'].toString();
        } else if (responseData.containsKey('message')) {
          message = responseData['message'].toString();
        }
      }
    }

    return ApiErrorModel(
      message: message,
      statusCode: statusCode,
      data: responseData,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'statusCode': statusCode,
      'code': code,
      'data': data,
    };
  }

  @override
  List<Object?> get props => [message, statusCode, code, data];
}
