import 'package:intl/intl.dart';

class DateTimeUtils {
  static String formatFullDate(DateTime dateTime) {
    return DateFormat('EEE, d MMM yyyy').format(dateTime); // e.g. Wed, 25 Aug 2026
  }

  static String formatShortDate(DateTime dateTime) {
    return DateFormat('d MMM yyyy').format(dateTime); // e.g. 25 Aug 2026
  }

  static String formatTime(DateTime dateTime) {
    return DateFormat('hh:mm a').format(dateTime); // e.g. 06:30 AM
  }

  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (minutes == 0) {
      return '${hours}h';
    }
    return '${hours}h ${minutes}m';
  }

  static String formatTimeAgo(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);
    if (difference.inDays > 7) {
      return formatShortDate(dateTime);
    } else if (difference.inDays >= 1) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours >= 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes >= 1) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
