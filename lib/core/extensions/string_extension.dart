extension StringExtension on String {
  /// Check if string is a valid email
  bool get isValidEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }

  /// Check if string is empty or null
  bool get isNullOrEmpty => isEmpty;

  /// Capitalize first letter
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  /// Check if string is a valid phone number (basic)
  bool get isValidPhoneNumber {
    final phoneRegex = RegExp(r'^[0-9]{10,15}$');
    return phoneRegex.hasMatch(this);
  }

  /// Check if string is a valid URL
  bool get isValidUrl {
    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    );
    return urlRegex.hasMatch(this);
  }

  /// Remove extra spaces
  String get removeExtraSpaces => replaceAll(RegExp(r'\s+'), ' ').trim();

  /// Check if string contains only letters
  bool get isAlpha => RegExp(r'^[a-zA-Z]+$').hasMatch(this);

  /// Check if string contains only numbers
  bool get isNumeric => RegExp(r'^[0-9]+$').hasMatch(this);

  /// Check if string contains only alphanumeric characters
  bool get isAlphaNumeric => RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);

  /// Reverse string
  String get reverse => split('').reversed.join('');

  /// Convert to title case
  String get toTitleCase => split(' ').map((word) => word.capitalize).join(' ');

  /// Get initials from a name
  String get getInitials =>
      split(' ').map((e) => e[0]).take(2).join().toUpperCase();

  /// Truncate string with ellipsis
  String truncate({int length = 20}) {
    if (this.length <= length) return this;
    return '${substring(0, length)}...';
  }

  /// Remove leading and trailing whitespace and truncate middle
  String get cleanString => trim().removeExtraSpaces;
}
