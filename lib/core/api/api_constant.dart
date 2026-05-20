class ApiConstant {
  static const String baseUrl = 'https://api.example.com';
  static const int connectTimeoutSeconds = 30;
  static const int receiveTimeoutSeconds = 30;

  // Endpoints
  static const String authLogin = '/auth/login';
  static const String authSignup = '/auth/signup';
  static const String authLogout = '/auth/logout';
  static const String authRefresh = '/auth/refresh';

  static const String userProfile = '/users/profile';
  static const String updateProfile = '/users/profile';

  static const String getHome = '/home';
}
