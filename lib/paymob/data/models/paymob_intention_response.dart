import 'package:equatable/equatable.dart';
import 'paymob_intention_request.dart';

/// Response body model for Paymob payment intention creation.
class PaymobIntentionResponse extends Equatable {
  final List<PaymentKey> paymentKeys;
  final int intentionOrderId;
  final String id;
  final IntentionDetail intentionDetail;
  final String clientSecret;
  final List<PaymentMethod> paymentMethods;
  final String specialReference;
  final IntentionExtrasResponse extras;
  final bool confirmed;
  final String status;
  final String created;
  final Map<String, dynamic>? cardDetail;
  final List<dynamic> cardTokens;
  final String object;

  const PaymobIntentionResponse({
    required this.paymentKeys,
    required this.intentionOrderId,
    required this.id,
    required this.intentionDetail,
    required this.clientSecret,
    required this.paymentMethods,
    required this.specialReference,
    required this.extras,
    required this.confirmed,
    required this.status,
    required this.created,
    this.cardDetail,
    required this.cardTokens,
    required this.object,
  });

  factory PaymobIntentionResponse.fromJson(Map<String, dynamic> json) {
    return PaymobIntentionResponse(
      paymentKeys: (json['payment_keys'] as List<dynamic>?)
              ?.map((e) => PaymentKey.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      intentionOrderId: json['intention_order_id'] as int? ?? 0,
      id: json['id'] as String? ?? '',
      intentionDetail: IntentionDetail.fromJson(
          json['intention_detail'] as Map<String, dynamic>? ?? const {}),
      clientSecret: json['client_secret'] as String? ?? '',
      paymentMethods: (json['payment_methods'] as List<dynamic>?)
              ?.map((e) => PaymentMethod.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      specialReference: json['special_reference'] as String? ?? '',
      extras: IntentionExtrasResponse.fromJson(
          json['extras'] as Map<String, dynamic>? ?? const {}),
      confirmed: json['confirmed'] as bool? ?? false,
      status: json['status'] as String? ?? '',
      created: json['created'] as String? ?? '',
      cardDetail: json['card_detail'] as Map<String, dynamic>?,
      cardTokens: json['card_tokens'] as List<dynamic>? ?? const [],
      object: json['object'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'payment_keys': paymentKeys.map((e) => e.toJson()).toList(),
      'intention_order_id': intentionOrderId,
      'id': id,
      'intention_detail': intentionDetail.toJson(),
      'client_secret': clientSecret,
      'payment_methods': paymentMethods.map((e) => e.toJson()).toList(),
      'special_reference': specialReference,
      'extras': extras.toJson(),
      'confirmed': confirmed,
      'status': status,
      'created': created,
      'card_tokens': cardTokens,
      'object': object,
    };
    if (cardDetail != null) {
      data['card_detail'] = cardDetail;
    }
    return data;
  }

  @override
  List<Object?> get props => [
        paymentKeys,
        intentionOrderId,
        id,
        intentionDetail,
        clientSecret,
        paymentMethods,
        specialReference,
        extras,
        confirmed,
        status,
        created,
        cardDetail,
        cardTokens,
        object,
      ];
}

/// Model representing a payment key from the intention response.
class PaymentKey extends Equatable {
  final int integration;
  final String key;
  final String gatewayType;
  final int? iframeId;
  final int orderId;

  const PaymentKey({
    required this.integration,
    required this.key,
    required this.gatewayType,
    this.iframeId,
    required this.orderId,
  });

  factory PaymentKey.fromJson(Map<String, dynamic> json) {
    return PaymentKey(
      integration: json['integration'] as int? ?? 0,
      key: json['key'] as String? ?? '',
      gatewayType: json['gateway_type'] as String? ?? '',
      iframeId: json['iframe_id'] as int?,
      orderId: json['order_id'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'integration': integration,
      'key': key,
      'gateway_type': gatewayType,
      'iframe_id': iframeId,
      'order_id': orderId,
    };
  }

  @override
  List<Object?> get props => [integration, key, gatewayType, iframeId, orderId];
}

/// Model representing the intention detail block.
class IntentionDetail extends Equatable {
  final int amount;
  final List<IntentionItem> items;
  final String currency;
  final IntentionBillingData billingData;

  const IntentionDetail({
    required this.amount,
    required this.items,
    required this.currency,
    required this.billingData,
  });

  factory IntentionDetail.fromJson(Map<String, dynamic> json) {
    return IntentionDetail(
      amount: json['amount'] as int? ?? 0,
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => IntentionItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      currency: json['currency'] as String? ?? '',
      billingData: IntentionBillingData.fromJson(
          json['billing_data'] as Map<String, dynamic>? ?? const {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'items': items.map((e) => e.toJson()).toList(),
      'currency': currency,
      'billing_data': billingData.toJson(),
    };
  }

  @override
  List<Object?> get props => [amount, items, currency, billingData];
}

/// Model representing a payment method detail block from the intention response.
class PaymentMethod extends Equatable {
  final int integrationId;
  final String? alias;
  final String name;
  final String methodType;
  final String currency;
  final bool live;
  final bool useCvcWithMoto;

  const PaymentMethod({
    required this.integrationId,
    this.alias,
    required this.name,
    required this.methodType,
    required this.currency,
    required this.live,
    required this.useCvcWithMoto,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      integrationId: json['integration_id'] as int? ?? 0,
      alias: json['alias'] as String?,
      name: json['name'] as String? ?? '',
      methodType: json['method_type'] as String? ?? '',
      currency: json['currency'] as String? ?? '',
      live: json['live'] as bool? ?? false,
      useCvcWithMoto: json['use_cvc_with_moto'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'integration_id': integrationId,
      'alias': alias,
      'name': name,
      'method_type': methodType,
      'currency': currency,
      'live': live,
      'use_cvc_with_moto': useCvcWithMoto,
    };
  }

  @override
  List<Object?> get props => [
        integrationId,
        alias,
        name,
        methodType,
        currency,
        live,
        useCvcWithMoto,
      ];
}

/// Model representing the response extras with creation and confirmation details.
class IntentionExtrasResponse extends Equatable {
  final Map<String, dynamic>? creationExtras;
  final Map<String, dynamic>? confirmationExtras;

  const IntentionExtrasResponse({
    this.creationExtras,
    this.confirmationExtras,
  });

  factory IntentionExtrasResponse.fromJson(Map<String, dynamic> json) {
    return IntentionExtrasResponse(
      creationExtras: json['creation_extras'] as Map<String, dynamic>?,
      confirmationExtras: json['confirmation_extras'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'creation_extras': creationExtras,
      'confirmation_extras': confirmationExtras,
    };
  }

  @override
  List<Object?> get props => [creationExtras, confirmationExtras];
}
