class AppRegex {
  /// Email regex pattern
  static final RegExp emailPattern = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  /// Phone number regex pattern (10-15 digits)
  static final RegExp phonePattern = RegExp(r'^[0-9]{10,15}$');

  /// URL regex pattern
  static final RegExp urlPattern = RegExp(
    r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
  );

  /// Alphanumeric pattern
  static final RegExp alphaNumericPattern = RegExp(r'^[a-zA-Z0-9]+$');

  /// Alphabetic pattern
  static final RegExp alphabeticPattern = RegExp(r'^[a-zA-Z]+$');

  /// Numeric pattern
  static final RegExp numericPattern = RegExp(r'^[0-9]+$');

  /// Password pattern (at least 8 chars, 1 uppercase, 1 lowercase, 1 number, 1 special char)
  static final RegExp passwordPattern = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
  );

  /// Simple password pattern (at least 6 chars)
  static final RegExp simplePasswordPattern = RegExp(r'^.{6,}$');

  /// Username pattern (3-20 chars, alphanumeric and underscore)
  static final RegExp usernamePattern = RegExp(r'^[a-zA-Z0-9_]{3,20}$');

  // Validation methods
  static bool isValidEmail(String email) => emailPattern.hasMatch(email);
  static bool isValidPhone(String phone) => phonePattern.hasMatch(phone);
  static bool isValidUrl(String url) => urlPattern.hasMatch(url);
  static bool isAlphaNumeric(String text) => alphaNumericPattern.hasMatch(text);
  static bool isAlphabetic(String text) => alphabeticPattern.hasMatch(text);
  static bool isNumeric(String text) => numericPattern.hasMatch(text);
  static bool isValidPassword(String password) =>
      passwordPattern.hasMatch(password);
  static bool isValidSimplePassword(String password) =>
      simplePasswordPattern.hasMatch(password);
  static bool isValidUsername(String username) =>
      usernamePattern.hasMatch(username);
}
