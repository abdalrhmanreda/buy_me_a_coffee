import 'package:equatable/equatable.dart';

class SignUpRequest extends Equatable {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;

  const SignUpRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email, 'password': password};
  }

  @override
  List<Object> get props => [name, email, password, confirmPassword];
}

class SignUpResponse extends Equatable {
  final String token;
  final String userId;
  final String email;
  final String name;

  const SignUpResponse({
    required this.token,
    required this.userId,
    required this.email,
    required this.name,
  });

  factory SignUpResponse.fromJson(Map<String, dynamic> json) {
    return SignUpResponse(
      token: json['token'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );
  }

  @override
  List<Object> get props => [token, userId, email, name];
}
