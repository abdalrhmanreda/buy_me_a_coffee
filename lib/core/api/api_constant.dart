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
  static const String scretKey = String.fromEnvironment(
    'PAYMOB_SECRET_KEY',
    defaultValue: '',
  );
  static const String apiKey = String.fromEnvironment(
    'PAYMOB_API_KEY',
    defaultValue: '',
  );
  static const String publicKey = String.fromEnvironment(
    'PAYMOB_PUBLIC_KEY',
    defaultValue: '',
  );

  static const String getHome = '/home';
  static const String paymobAuth = 'api/auth/tokens';
  static List<int> paymentMethodsIds = [4366762, 4380726];
}
