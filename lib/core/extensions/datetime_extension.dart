import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  /// Format date as 'dd/MM/yyyy'
  String get formatted => DateFormat('dd/MM/yyyy').format(this);

  /// Format date and time as 'dd/MM/yyyy HH:mm'
  String get formattedWithTime => DateFormat('dd/MM/yyyy HH:mm').format(this);

  /// Format time as 'HH:mm'
  String get timeFormatted => DateFormat('HH:mm').format(this);

  /// Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Check if date is tomorrow
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year &&
        month == tomorrow.month &&
        day == tomorrow.day;
  }

  /// Get days from now
  int get daysFromNow => difference(DateTime.now()).inDays;

  /// Check if date is in the past
  bool get isPast => isBefore(DateTime.now());

  /// Check if date is in the future
  bool get isFuture => isAfter(DateTime.now());

  /// Get age from birthdate
  int get age {
    final now = DateTime.now();
    var age = now.year - year;
    if (month > now.month || (month == now.month && day > now.day)) {
      age--;
    }
    return age;
  }

  /// Format as relative time (e.g., "2 hours ago", "tomorrow")
  String get relativeTime {
    final duration = DateTime.now().difference(this);

    if (isToday) return 'Today at ${DateFormat('HH:mm').format(this)}';
    if (isYesterday) return 'Yesterday at ${DateFormat('HH:mm').format(this)}';
    if (isTomorrow) return 'Tomorrow at ${DateFormat('HH:mm').format(this)}';

    if (duration.inSeconds < 60) return 'Just now';
    if (duration.inMinutes < 60) return '${duration.inMinutes}m ago';
    if (duration.inHours < 24) return '${duration.inHours}h ago';
    if (duration.inDays < 7) return '${duration.inDays}d ago';

    return formatted;
  }

  /// Get month name
  String get monthName => DateFormat('MMMM').format(this);

  /// Get day name
  String get dayName => DateFormat('EEEE').format(this);

  /// Get start of day (00:00:00)
  DateTime get startOfDay => DateTime(year, month, day);

  /// Get end of day (23:59:59)
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59);

  /// Get start of month
  DateTime get startOfMonth => DateTime(year, month, 1);

  /// Get end of month
  DateTime get endOfMonth => DateTime(year, month + 1, 0);

  /// Get start of year
  DateTime get startOfYear => DateTime(year, 1, 1);

  /// Get end of year
  DateTime get endOfYear => DateTime(year, 12, 31);
}
