import 'package:equatable/equatable.dart';

/// Request body model for Paymob authentication token request.
class PaymobAuthRequest extends Equatable {
  final String apiKey;

  const PaymobAuthRequest({required this.apiKey});

  factory PaymobAuthRequest.fromJson(Map<String, dynamic> json) {
    return PaymobAuthRequest(
      apiKey: json['api_key'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'api_key': apiKey,
    };
  }

  @override
  List<Object?> get props => [apiKey];
}
