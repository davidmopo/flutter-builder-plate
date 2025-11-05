import 'package:intl/intl.dart';

/// Formatters for dates, numbers, and other data
class Formatters {
  // Prevent instantiation
  Formatters._();

  // Date formatters
  static final DateFormat _dateFormat = DateFormat('MMM dd, yyyy');
  static final DateFormat _timeFormat = DateFormat('hh:mm a');
  static final DateFormat _dateTimeFormat = DateFormat('MMM dd, yyyy hh:mm a');
  static final DateFormat _shortDateFormat = DateFormat('MM/dd/yyyy');
  static final DateFormat _longDateFormat = DateFormat('EEEE, MMMM dd, yyyy');

  /// Format date (e.g., "Jan 01, 2024")
  static String date(DateTime date) {
    return _dateFormat.format(date);
  }

  /// Format time (e.g., "02:30 PM")
  static String time(DateTime date) {
    return _timeFormat.format(date);
  }

  /// Format date and time (e.g., "Jan 01, 2024 02:30 PM")
  static String dateTime(DateTime date) {
    return _dateTimeFormat.format(date);
  }

  /// Format short date (e.g., "01/01/2024")
  static String shortDate(DateTime date) {
    return _shortDateFormat.format(date);
  }

  /// Format long date (e.g., "Monday, January 01, 2024")
  static String longDate(DateTime date) {
    return _longDateFormat.format(date);
  }

  /// Format relative time (e.g., "2 hours ago", "Just now")
  static String relativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return '$days ${days == 1 ? 'day' : 'days'} ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    }
  }

  /// Format currency (e.g., "$1,234.56")
  static String currency(double amount, {String symbol = '\$'}) {
    final formatter = NumberFormat.currency(symbol: symbol, decimalDigits: 2);
    return formatter.format(amount);
  }

  /// Format number with commas (e.g., "1,234,567")
  static String number(num value) {
    final formatter = NumberFormat('#,###');
    return formatter.format(value);
  }

  /// Format decimal (e.g., "1,234.56")
  static String decimal(double value, {int decimalPlaces = 2}) {
    final formatter = NumberFormat('#,##0.${'0' * decimalPlaces}');
    return formatter.format(value);
  }

  /// Format percentage (e.g., "75.5%")
  static String percentage(double value, {int decimalPlaces = 1}) {
    final formatter = NumberFormat('#,##0.${'0' * decimalPlaces}');
    return '${formatter.format(value)}%';
  }

  /// Format file size (e.g., "1.5 MB")
  static String fileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    } else {
      return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
    }
  }

  /// Format duration (e.g., "2h 30m")
  static String duration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }

  /// Format phone number (e.g., "(123) 456-7890")
  static String phoneNumber(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'\D'), '');
    if (cleaned.length == 10) {
      return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
    }
    return phone;
  }

  /// Format credit card number (e.g., "**** **** **** 1234")
  static String creditCard(String cardNumber, {bool maskAll = false}) {
    final cleaned = cardNumber.replaceAll(RegExp(r'\s'), '');
    if (maskAll) {
      return '**** **** **** ****';
    }
    if (cleaned.length >= 4) {
      final lastFour = cleaned.substring(cleaned.length - 4);
      return '**** **** **** $lastFour';
    }
    return cardNumber;
  }

  /// Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  /// Capitalize each word
  static String capitalizeWords(String text) {
    return text.split(' ').map((word) => capitalize(word)).join(' ');
  }

  /// Truncate text with ellipsis
  static String truncate(String text, int maxLength, {String ellipsis = '...'}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}$ellipsis';
  }

  /// Format initials (e.g., "John Doe" -> "JD")
  static String initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[parts.length - 1][0]}'.toUpperCase();
  }

  /// Format list to string (e.g., ["A", "B", "C"] -> "A, B, and C")
  static String list(List<String> items, {String separator = ', ', String lastSeparator = ' and '}) {
    if (items.isEmpty) return '';
    if (items.length == 1) return items[0];
    if (items.length == 2) return '${items[0]}$lastSeparator${items[1]}';
    
    final allButLast = items.sublist(0, items.length - 1).join(separator);
    return '$allButLast$separator$lastSeparator${items.last}';
  }
}

