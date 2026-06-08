import 'package:equatable/equatable.dart';

/// Request body model for creating a Paymob payment intention.
class PaymobIntentionRequest extends Equatable {
  final int amount;
  final String currency;
  final List<dynamic> paymentMethods;
  final List<IntentionItem> items;
  final IntentionBillingData billingData;
  final Map<String, dynamic>? extras;
  final String? specialReference;
  final int? expiration;
  final String? notificationUrl;
  final String? redirectionUrl;

  const PaymobIntentionRequest({
    required this.amount,
    required this.currency,
    required this.paymentMethods,
    required this.items,
    required this.billingData,
    this.extras,
    this.specialReference,
    this.expiration,
    this.notificationUrl,
    this.redirectionUrl,
  });

  factory PaymobIntentionRequest.fromJson(Map<String, dynamic> json) {
    return PaymobIntentionRequest(
      amount: json['amount'] as int? ?? 0,
      currency: json['currency'] as String? ?? '',
      paymentMethods: json['payment_methods'] as List<dynamic>? ?? const [],
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => IntentionItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      billingData: IntentionBillingData.fromJson(
          json['billing_data'] as Map<String, dynamic>? ?? const {}),
      extras: json['extras'] as Map<String, dynamic>?,
      specialReference: json['special_reference'] as String?,
      expiration: json['expiration'] as int?,
      notificationUrl: json['notification_url'] as String?,
      redirectionUrl: json['redirection_url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'amount': amount,
      'currency': currency,
      'payment_methods': paymentMethods,
      'items': items.map((e) => e.toJson()).toList(),
      'billing_data': billingData.toJson(),
    };
    if (extras != null) data['extras'] = extras;
    if (specialReference != null) data['special_reference'] = specialReference;
    if (expiration != null) data['expiration'] = expiration;
    if (notificationUrl != null) data['notification_url'] = notificationUrl;
    if (redirectionUrl != null) data['redirection_url'] = redirectionUrl;
    return data;
  }

  @override
  List<Object?> get props => [
        amount,
        currency,
        paymentMethods,
        items,
        billingData,
        extras,
        specialReference,
        expiration,
        notificationUrl,
        redirectionUrl,
      ];
}

/// Model representing a single item in the payment intention request or response.
class IntentionItem extends Equatable {
  final String name;
  final int amount;
  final String description;
  final int quantity;
  final String? image;

  const IntentionItem({
    required this.name,
    required this.amount,
    required this.description,
    required this.quantity,
    this.image,
  });

  factory IntentionItem.fromJson(Map<String, dynamic> json) {
    return IntentionItem(
      name: json['name'] as String? ?? '',
      amount: json['amount'] as int? ?? 0,
      description: json['description'] as String? ?? '',
      quantity: json['quantity'] as int? ?? 1,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'name': name,
      'amount': amount,
      'description': description,
      'quantity': quantity,
    };
    if (image != null) {
      data['image'] = image;
    }
    return data;
  }

  @override
  List<Object?> get props => [name, amount, description, quantity, image];
}

/// Model representing billing data in the payment intention request or response.
class IntentionBillingData extends Equatable {
  final String? apartment;
  final String? firstName;
  final String? lastName;
  final String? street;
  final String? building;
  final String? phoneNumber;
  final String? city;
  final String? country;
  final String? email;
  final String? floor;
  final String? state;
  final String? shippingMethod;
  final String? postalCode;

  const IntentionBillingData({
    this.apartment,
    this.firstName,
    this.lastName,
    this.street,
    this.building,
    this.phoneNumber,
    this.city,
    this.country,
    this.email,
    this.floor,
    this.state,
    this.shippingMethod,
    this.postalCode,
  });

  factory IntentionBillingData.fromJson(Map<String, dynamic> json) {
    return IntentionBillingData(
      apartment: json['apartment'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      street: json['street'] as String?,
      building: json['building'] as String?,
      phoneNumber: json['phone_number'] as String?,
      city: json['city'] as String?,
      country: json['country'] as String?,
      email: json['email'] as String?,
      floor: json['floor'] as String?,
      state: json['state'] as String?,
      shippingMethod: json['shipping_method'] as String?,
      postalCode: json['postal_code'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (apartment != null) data['apartment'] = apartment;
    if (firstName != null) data['first_name'] = firstName;
    if (lastName != null) data['last_name'] = lastName;
    if (street != null) data['street'] = street;
    if (building != null) data['building'] = building;
    if (phoneNumber != null) data['phone_number'] = phoneNumber;
    if (city != null) data['city'] = city;
    if (country != null) data['country'] = country;
    if (email != null) data['email'] = email;
    if (floor != null) data['floor'] = floor;
    if (state != null) data['state'] = state;
    if (shippingMethod != null) data['shipping_method'] = shippingMethod;
    if (postalCode != null) data['postal_code'] = postalCode;
    return data;
  }

  @override
  List<Object?> get props => [
        apartment,
        firstName,
        lastName,
        street,
        building,
        phoneNumber,
        city,
        country,
        email,
        floor,
        state,
        shippingMethod,
        postalCode,
      ];
}
