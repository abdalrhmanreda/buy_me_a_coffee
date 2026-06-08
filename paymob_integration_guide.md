# Paymob Payment Integration Guide for Flutter

This comprehensive guide details the complete payment flow, native platform setups, and standard architecture for integrating the Paymob Payment SDK within Flutter applications.

---

## 🧭 Complete Architecture & Payment Flow

Integrating Paymob in your Flutter app follows a robust **4-Step Clean Architecture Sequence** connecting your Flutter state management to Paymob’s remote APIs and native SDK overlays.

```mermaid
sequenceDiagram
    autonumber
    actor User as User (App UI)
    participant Cubit as ShoeCubit (State Management)
    participant Repo as PaymobRepo (Data Repository)
    participant Api as ApiServices (Retrofit API Service)
    participant SDK as Paymob Flutter SDK (Platform Channel Bridge)

    User->>Cubit: Triggers checkout action (createPaymentIntenetion)
    
    rect rgb(20, 20, 20)
    Note over Cubit, Api: Step 1: Authentication
    Cubit->>Repo: paymobAuth(apiKey)
    Repo->>Api: POST /api/auth/tokens
    Api-->>Cubit: PaymobAuthResponse (Dynamic Merchant Token)
    end
    
    rect rgb(20, 20, 20)
    Note over Cubit, Api: Step 2: Create Intention
    Cubit->>Repo: createIntenetion(PaymobIntentionRequest)
    Repo->>Api: POST /v1/intention/ (using Authorization Secret Key)
    Api-->>Cubit: PaymobIntentionResponse (contains clientSecret & unique id)
    end
    
    rect rgb(20, 20, 20)
    Note over Cubit, SDK: Step 3: Trigger Native SDK UI
    Cubit-->>User: Emits response update (triggers BlocListener)
    User->>SDK: Paymob.pay(clientSecret, publicKey)
    SDK->>User: Renders secure native payment UI (Credit Card/Digital Wallet)
    end
    
    rect rgb(20, 20, 20)
    Note over SDK, User: Step 4: Callback Resolution
    User->>SDK: Enters card details & confirms
    SDK-->>User: Completes flow and outputs result (status: success/failed/pending)
    end
```

---

## 🛠️ Step-by-Step Native Setup

### 📋 Prerequisites
* **Android**: Minimum SDK `23`, Compile SDK `33+`
* **iOS**: Minimum iOS `13.0`, Swift `5.0+`
* Run: `flutter pub add paymob`

---

### 🤖 Android Setup

1. **Download the AAR File**:
   * Obtain the native Paymob Android SDK **Version 1.8.1** (AAR).
2. **Add SDK to Workspace Directory**:
   * Create the local folder directory under your `android` folder:
     `android/libs/com/paymob/sdk/Paymob-SDK/1.8.1/`
   * Place the downloaded AAR archive file inside:
     `android/libs/com/paymob/sdk/Paymob-SDK/1.8.1/Paymob-SDK-1.8.1.aar`
3. **Configure Repositories in Project-level `android/build.gradle.kts`**:
   Ensure the local `libs` directory is included in `allprojects`:
   ```kotlin
   allprojects {
       repositories {
           google()
           mavenCentral()
           maven {
               url = uri("https://jitpack.io")
           }
           maven {
               url = rootProject.projectDir.toURI().resolve("libs")
           }
       }
   }
   ```
4. **Configure Repositories in `android/settings.gradle.kts`**:
   Add the local path mapping inside `pluginManagement`:
   ```kotlin
   pluginManagement {
       repositories {
           google()
           mavenCentral()
           gradlePluginPortal()
           maven {
               url = uri("https://jitpack.io")
           }
           maven {
               url = rootProject.projectDir.toURI().resolve("libs")
           }
       }
   }
   ```
5. **Enable Data Binding in App-level `android/app/build.gradle.kts`**:
   Inside the `android { ... }` configuration, append the following setting:
   ```kotlin
   android {
       buildFeatures {
           dataBinding = true
       }
   }
   ```

---

### 🍏 iOS Setup

1. **Download the XCFramework**:
   * Obtain the native Paymob iOS SDK **Version 1.3.3** (`PaymobSDK.xcframework`).
2. **Place in frameworks directory**:
   * Create the Frameworks subdirectory inside `ios` if it is missing: `ios/Frameworks/`
   * Paste the entire `PaymobSDK.xcframework` directory into `ios/Frameworks/`.
3. **Add SDK to Xcode Configuration**:
   * Open `ios/Runner.xcworkspace` in Xcode.
   * Highlight the **Runner** project directory -> Navigate to the **General** tab of the **Runner** Target.
   * Scroll down to **Frameworks, Libraries, and Embedded Content**.
   * Drag `PaymobSDK.xcframework` into the section and toggle its embedding status to **Embed & Sign**.

---

## 💻 Complete Flutter Source Code Implementation

Below is the complete implementation of every module in the Flutter payment chain, using Retrofit, BLoC (Cubit), and clean models.

### 1️⃣ API Constants Configuration
Contains endpoint patterns, baseUrl, public keys, and static method lists.
```dart
// lib/core/api/api_constant.dart

class ApiConstant {
  static const String baseUrl = 'https://accept.paymob.com/';
  static const String createIntenetion = '/v1/intention/';
  static const int connectTimeoutSeconds = 30;
  static const int receiveTimeoutSeconds = 30;

  // Endpoints
  static const String authLogin = '/auth/login';
  static const String authSignup = '/auth/signup';
  static const String authLogout = '/auth/logout';
  static const String authRefresh = '/auth/refresh';
  static const String userProfile = '/users/profile';
  static const String updateProfile = '/users/profile';
  
  static const String scretKey = 'egy_sk_test_...'; // Your Secret Key
  static const String apiKey = 'ZXlKaG...'; // Your API Key
  static const String publicKey = 'egy_pk_test_...'; // Your Public Key

  static const String getHome = '/home';
  static const String paymobAuth = 'api/auth/tokens';
  static List<int> paymentMethodsIds = [4366762, 4380726]; // Card and Wallet Method integration IDs
}
```

---

### 2️⃣ Models Layer (Authentication & Intentions)

#### A. Paymob Authentication Request
```dart
// lib/paymob/data/models/paymob_auth_request.dart

import 'package:equatable/equatable.dart';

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
```

#### B. Paymob Authentication Response
```dart
// lib/paymob/data/models/paymob_auth_response.dart

import 'package:equatable/equatable.dart';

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
```

#### C. Paymob Intention Request Model
```dart
// lib/paymob/data/models/paymob_intention_request.dart

import 'package:equatable/equatable.dart';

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
```

#### D. Paymob Intention Response Model
```dart
// lib/paymob/data/models/paymob_intention_response.dart

import 'package:equatable/equatable.dart';
import 'paymob_intention_request.dart';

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
```

---

### 3️⃣ Network Client (Retrofit HTTP Services)
Acts as the central router communicating directly with the Paymob URL nodes.
```dart
// lib/core/api/api_services.dart

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../paymob/data/models/paymob_auth_request.dart';
import '../../paymob/data/models/paymob_auth_response.dart';
import '../../paymob/data/models/paymob_intention_request.dart';
import '../../paymob/data/models/paymob_intention_response.dart';
import 'api_constant.dart';

part 'api_services.g.dart';

@RestApi(baseUrl: ApiConstant.baseUrl)
abstract class ApiServices {
  factory ApiServices(Dio dio, {String? baseUrl}) = _ApiServices;

  @POST(ApiConstant.paymobAuth)
  Future<PaymobAuthResponse> paymobAuth(@Body() PaymobAuthRequest body);

  @POST(ApiConstant.createIntenetion)
  Future<PaymobIntentionResponse> createIntenetion(
    @Header('Authorization') String authorization,
    @Body() PaymobIntentionRequest body,
  );
}
```

---

### 4️⃣ Data Repository Layer
Integrates the Retrofit client API services and safely processes response signatures using functional error-handling patterns (`Dartz` `Either`).
```dart
// lib/paymob/data/repo/paymob_repo.dart

import 'package:buy_me_a_coffee/core/api/api_constant.dart';
import 'package:buy_me_a_coffee/core/api/api_error_model.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_auth_request.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_auth_response.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_intention_request.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_intention_response.dart';
import 'package:dartz/dartz.dart';
import '../../../core/api/api_services.dart';

class PaymobRepo {
  final ApiServices apiServices;
  PaymobRepo(this.apiServices);

  Future<Either<ApiErrorModel, PaymobAuthResponse>> paymobAuth({
    required PaymobAuthRequest body,
  }) async {
    try {
      final response = await apiServices.paymobAuth(body);
      return Right(response);
    } catch (e) {
      return Left(ApiErrorModel.fromException(e));
    }
  }

  Future<Either<ApiErrorModel, PaymobIntentionResponse>> createIntenetion({
    required PaymobIntentionRequest body,
    String? token,
  }) async {
    try {
      final authToken = token ?? 'Token ${ApiConstant.scretKey}';
      final response = await apiServices.createIntenetion(authToken, body);
      return Right(response);
    } catch (e) {
      return Left(ApiErrorModel.fromException(e));
    }
  }
}
```

---

### 5️⃣ BLoC / State Management Layer (ShoeCubit)
Handles UI state flows. Sequentially chains the payment steps together: Auth Token retrieval, payment intention creation, and state emissions to trigger the UI listener.
```dart
// lib/paymob/logic/shoe_cubit.dart

import 'package:buy_me_a_coffee/core/api/api_constant.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_auth_request.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_intention_request.dart';
import 'package:buy_me_a_coffee/paymob/data/repo/paymob_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'shoe_state.dart';

class ShoeCubit extends Cubit<ShoeState> {
  final PaymobRepo paymobRepo;
  
  ShoeCubit({required this.paymobRepo}) : super(ShoeState.initial());

  void createPaymentIntenetion([PaymobIntentionRequest? body]) async {
    emit(state.copyWith(buyState: BuyState.processing));

    // 1. Authenticate with your dynamic API Key
    final authRes = await paymobRepo.paymobAuth(
      body: const PaymobAuthRequest(apiKey: ApiConstant.apiKey),
    );

    authRes.fold(
      (authFailure) {
        emit(
          state.copyWith(
            buyState: BuyState.idle,
            toastMessage: 'Auth Failure: ${authFailure.message}',
          ),
        );
      },
      (authSuccess) async {
        // Dynamic Token generated during active authentication block
        final dynamicToken = 'Token ${ApiConstant.scretKey}';

        // 2. Build the exact billing intention payload
        final reqBody = body ?? PaymobIntentionRequest(
          amount: (state.shoe.currentVariant.price * 100).toInt(), // Cents
          currency: 'EGP',
          paymentMethods: ApiConstant.paymentMethodsIds,
          items: [
            IntentionItem(
              name: state.shoe.currentVariant.name,
              amount: (state.shoe.currentVariant.price * 100).toInt(),
              description: state.shoe.currentVariant.subtitle,
              quantity: 1,
            ),
          ],
          billingData: const IntentionBillingData(
            apartment: 'dummy',
            firstName: 'Andrea',
            lastName: 'Nicolas',
            street: 'dummy',
            building: 'dummy',
            phoneNumber: '+201010101010',
            city: 'Cairo',
            country: 'Egypt',
            email: 'test@test.com',
            floor: 'dummy',
            state: 'Cairo',
          ),
        );

        // 3. Initiate intention request
        final res = await paymobRepo.createIntenetion(
          body: reqBody,
          token: dynamicToken,
        );

        res.fold(
          (failure) {
            emit(
              state.copyWith(
                buyState: BuyState.idle,
                toastMessage: failure.message,
              ),
            );
          },
          (response) {
            emit(
              state.copyWith(
                buyState: BuyState.done,
                response: response,
                toastMessage: '🎉 Intention created successfully!',
              ),
            );
          },
        );
      },
    );
  }
}
```

---

### 6️⃣ UI Overlay Integration (PaymobScreen)
Renders the client's shop views and contains a listener that triggers the secure Paymob Native Overlay as soon as a payment intention token has been confirmed.
```dart
// lib/paymob/ui/screens/paymob_screen.dart

import 'dart:async';
import 'package:buy_me_a_coffee/core/api/api_constant.dart';
import 'package:buy_me_a_coffee/core/di/dependancy_injection.dart';
import 'package:buy_me_a_coffee/paymob/logic/shoe_cubit.dart';
import 'package:buy_me_a_coffee/paymob/logic/shoe_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paymob/paymob.dart';

class PaymobScreen extends StatelessWidget {
  const PaymobScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ShoeCubit>(),
      child: const _ShoeView(),
    );
  }
}

class _ShoeView extends StatefulWidget {
  const _ShoeView();
  @override
  State<_ShoeView> createState() => _ShoeViewState();
}

class _ShoeViewState extends State<_ShoeView> {
  String? _lastIntentionId;

  @override
  Widget build(BuildContext context) {
    return BlocListener<ShoeCubit, ShoeState>(
      listenWhen: (p, c) =>
          (c.response != null && c.response?.id != p.response?.id),
      listener: (ctx, state) {
        if (state.response != null && state.response?.id != _lastIntentionId) {
          _lastIntentionId = state.response?.id;

          // Launches the platform-native payment gateway module sheet
          Paymob.pay(
            publicKey: ApiConstant.publicKey,
            clientSecret: state.response!.clientSecret,
            appName: 'Premium Shoe Store',
            buttonBackgroundColor: Colors.black,
            buttonTextColor: Colors.white,
            saveCardDefault: true,
            showSaveCard: true,
          ).then((result) {
            // Evaluates payment status
            debugPrint("Payment Result Status: ${result.status.name}");
          });
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0A100C),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              context.read<ShoeCubit>().createPaymentIntenetion();
            },
            child: const Text('Buy Shoe via Paymob'),
          ),
        ),
      ),
    );
  }
}
```
