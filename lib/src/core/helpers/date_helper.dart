
import 'package:easy_localization/easy_localization.dart';

class DateHelper {

  static String formatArabicDate(DateTime? dateTime) {
    if (dateTime == null) return '';

    final localDate = dateTime.toLocal();

    final day = DateFormat('d', 'ar').format(localDate);
    final month = DateFormat('MMMM', 'ar').format(localDate);
    final time = DateFormat('hh:mm', 'ar').format(localDate);
    final timeC = DateFormat('a', 'ar').format(localDate);


    return '$day $month، $time $timeC';
  }
}