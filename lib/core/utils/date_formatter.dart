import 'package:intl/intl.dart';

/// Utility untuk memformat tanggal dan waktu
class DateFormatter {
  /// Format tanggal ke string (contoh: 21 Jan 2025)
  static String formatDate(DateTime date) {
    return DateFormat('d MMM yyyy').format(date);
  }

  /// Format tanggal dan waktu ke string (contoh: 21 Jan 2025, 14:30)
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('d MMM yyyy, HH:mm').format(dateTime);
  }

  /// Format waktu saja (contoh: 14:30)
  static String formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  /// Format tanggal relatif (contoh: Hari ini, Besok, Kemarin)
  static String formatRelativeDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDate = DateTime(date.year, date.month, date.day);

    final difference = targetDate.difference(today).inDays;

    switch (difference) {
      case 0:
        return 'Hari ini';
      case 1:
        return 'Besok';
      case -1:
        return 'Kemarin';
      case 2:
        return 'Lusa';
      case -2:
        return '2 hari lalu';
      default:
        if (difference > 0) {
          return '$difference hari lagi';
        } else {
          return '${difference.abs()} hari lalu';
        }
    }
  }

  /// Format durasi (contoh: 1 jam 30 menit)
  static String formatDuration(int minutes) {
    if (minutes < 60) {
      return '$minutes menit';
    }

    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;

    if (remainingMinutes == 0) {
      return hours == 1 ? '1 jam' : '$hours jam';
    }

    return '$hours jam $remainingMinutes menit';
  }

  /// Cek apakah dua tanggal sama (ignore time)
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  /// Ambil awal hari (00:00:00)
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Ambil akhir hari (23:59:59)
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }

  /// Format bulan dan tahun (contoh: Januari 2025)
  static String formatMonthYear(DateTime date) {
    return DateFormat('MMMM yyyy', 'id_ID').format(date);
  }

  /// Format hari dalam minggu (contoh: Senin)
  static String formatDayOfWeek(DateTime date) {
    return DateFormat('EEEE', 'id_ID').format(date);
  }
}
