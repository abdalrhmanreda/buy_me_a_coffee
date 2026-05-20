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
    return ApiErrorModel(
      message: exception.toString(),
      statusCode: null,
      code: null,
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
