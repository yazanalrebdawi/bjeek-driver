
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DateHelper {

  static String formatArabicDate(DateTime? dateTime, {BuildContext? context}) {
    if (dateTime == null) return '';

    final localDate = dateTime.toLocal();
    
    // Get locale from context if provided, otherwise default to Arabic
    String localeCode = 'ar'; // default
    if (context != null) {
      localeCode = context.locale.languageCode;
    }

    final day = DateFormat('d', localeCode).format(localDate);
    final month = DateFormat('MMMM', localeCode).format(localDate);
    final time = DateFormat('hh:mm', localeCode).format(localDate);
    final timeC = DateFormat('a', localeCode).format(localDate);

    // Use Arabic comma for Arabic locale, regular comma for English
    final separator = localeCode == 'ar' ? '،' : ',';
    return '$day $month$separator $time $timeC';
  }
}