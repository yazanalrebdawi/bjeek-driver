
import 'package:flutter/services.dart';

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}



class IbanInputFormatter extends TextInputFormatter {
  static const int _maxIbanLength = 34;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // إزالة المسافات
    String text = newValue.text.replaceAll(' ', '');

    // Uppercase
    text = text.toUpperCase();

    // السماح فقط A-Z و 0-9
    text = text.replaceAll(RegExp(r'[^A-Z0-9]'), '');

    // حد أقصى لطول IBAN
    if (text.length > _maxIbanLength) {
      text = text.substring(0, _maxIbanLength);
    }

    // إضافة مسافة كل 4 خانات
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      if ((i + 1) % 4 == 0 && i + 1 != text.length) {
        buffer.write(' ');
      }
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}


class BankAccountNumberFormatter extends TextInputFormatter {
  static const int _maxLength = 18;

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    // إزالة المسافات
    String text = newValue.text.replaceAll(' ', '');

    // أرقام فقط
    text = text.replaceAll(RegExp(r'[^0-9]'), '');

    // حد أقصى للطول
    if (text.length > _maxLength) {
      text = text.substring(0, _maxLength);
    }

    // إضافة مسافة كل 4 أرقام
    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      if ((i + 1) % 4 == 0 && i + 1 != text.length) {
        buffer.write(' ');
      }
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

