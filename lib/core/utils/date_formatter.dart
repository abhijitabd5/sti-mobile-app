import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

class DateFormatter {
  // Date formatters
  static final DateFormat _dateFormat = DateFormat(AppConstants.dateFormat);
  static final DateFormat _timeFormat = DateFormat(AppConstants.timeFormat);
  static final DateFormat _dateTimeFormat = DateFormat(AppConstants.dateTimeFormat);
  static final DateFormat _apiDateFormat = DateFormat(AppConstants.apiDateFormat);
  static final DateFormat _apiDateTimeFormat = DateFormat(AppConstants.apiDateTimeFormat);
  
  // Format date (dd MMM yyyy)
  static String formatDate(DateTime date) {
    return _dateFormat.format(date);
  }
  
  // Format time (hh:mm a)
  static String formatTime(DateTime date) {
    return _timeFormat.format(date);
  }
  
  // Format date and time (dd MMM yyyy, hh:mm a)
  static String formatDateTime(DateTime date) {
    return _dateTimeFormat.format(date);
  }
  
  // Format date for API (yyyy-MM-dd)
  static String formatApiDate(DateTime date) {
    return _apiDateFormat.format(date);
  }
  
  // Format date and time for API (yyyy-MM-ddTHH:mm:ss.SSSZ)
  static String formatApiDateTime(DateTime date) {
    return _apiDateTimeFormat.format(date);
  }
  
  // Parse API date string
  static DateTime? parseApiDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    
    try {
      return _apiDateFormat.parse(dateString);
    } catch (e) {
      return null;
    }
  }
  
  // Parse API date-time string
  static DateTime? parseApiDateTime(String? dateTimeString) {
    if (dateTimeString == null || dateTimeString.isEmpty) return null;
    
    try {
      return DateTime.parse(dateTimeString);
    } catch (e) {
      return null;
    }
  }
  
  // Get relative time (e.g., "2 hours ago", "yesterday")
  static String getRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 7) {
      return formatDate(date);
    } else if (difference.inDays > 1) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inHours > 1) {
      return '${difference.inHours} hours ago';
    } else if (difference.inHours == 1) {
      return '1 hour ago';
    } else if (difference.inMinutes > 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inMinutes == 1) {
      return '1 minute ago';
    } else {
      return 'Just now';
    }
  }
  
  // Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
           date.month == now.month &&
           date.day == now.day;
  }
  
  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year &&
           date.month == yesterday.month &&
           date.day == yesterday.day;
  }
  
  // Get start of day
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  // Get end of day
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }
  
  // Get age from date of birth
  static int getAge(DateTime dateOfBirth) {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    
    return age;
  }
}