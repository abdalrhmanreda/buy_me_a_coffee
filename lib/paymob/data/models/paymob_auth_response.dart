import 'package:equatable/equatable.dart';

/// Response body model for Paymob authentication token request.
class PaymobAuthResponse extends Equatable {
  final PaymobProfile profile;
  final String token;

  const PaymobAuthResponse({
    required this.profile,
    required this.token,
  });

  factory PaymobAuthResponse.fromJson(Map<String, dynamic> json) {
    return PaymobAuthResponse(
      profile: PaymobProfile.fromJson(
          json['profile'] as Map<String, dynamic>? ?? const {}),
      token: json['token'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'profile': profile.toJson(),
      'token': token,
    };
  }

  @override
  List<Object?> get props => [profile, token];
}

class PaymobProfile extends Equatable {
  final int id;
  final PaymobUser user;
  final String companyName;
  final List<String> phones;
  final List<String> companyEmails;

  const PaymobProfile({
    required this.id,
    required this.user,
    required this.companyName,
    required this.phones,
    required this.companyEmails,
  });

  factory PaymobProfile.fromJson(Map<String, dynamic> json) {
    return PaymobProfile(
      id: json['id'] as int? ?? 0,
      user: PaymobUser.fromJson(
          json['user'] as Map<String, dynamic>? ?? const {}),
      companyName: json['company_name'] as String? ?? '',
      phones: (json['phones'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      companyEmails: (json['company_emails'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'company_name': companyName,
      'phones': phones,
      'company_emails': companyEmails,
    };
  }

  @override
  List<Object?> get props => [id, user, companyName, phones, companyEmails];
}

class PaymobUser extends Equatable {
  final int id;
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final bool isActive;

  const PaymobUser({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.isActive,
  });

  factory PaymobUser.fromJson(Map<String, dynamic> json) {
    return PaymobUser(
      id: json['id'] as int? ?? 0,
      username: json['username'] as String? ?? '',
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      isActive: json['is_active'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'is_active': isActive,
    };
  }

  @override
  List<Object?> get props => [id, username, firstName, lastName, email, isActive];
}
