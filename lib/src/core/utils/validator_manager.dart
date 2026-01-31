// ignore_for_file: use_build_context_synchronously

import 'package:network/extensions/string_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:network/extensions/string_extension.dart';

class ValidatorManager {
  ValidatorManager._();

  static final _regex = AppRegex();

  /// ================= EMAIL =================
  static String? email(String? value) {
    if (!value.nullValidate()) {
      return 'validate_null'.tr();
    }
    if (!_regex.email.hasMatch(value!)) {
      return 'email_error_message'.tr();
    }
    return null;
  }

  /// ================= PASSWORD =================
  static String? password(String? value, {int minLength = 6}) {
    if (!value.nullValidate()) {
      return 'validate_null'.tr();
    }
    if (value!.length < minLength) {
      return 'password_short'.tr();
    }
    return null;
  }

  static String? confirmPassword(String? password, String? confirmPassword) {
    if (!password.nullValidate() || !confirmPassword.nullValidate()) {
      return 'validate_null'.tr();
    }
    if (password != confirmPassword) {
      return 'enter identical values'.tr();
    }
    return null;
  }

  /// ================= PHONE =================
  static String? phone(String? value, {bool allowNull = false}) {
    if (!value.nullValidate()) {
      return allowNull ? null : 'validate_null'.tr();
    }

    final number = num.tryParse(value!);
    if (number == null) {
      return 'un_valid_phone_number'.tr();
    }
    return null;
  }

  static String? saudiPhone(String? value) {
    if (!value.nullValidate()) {
      return 'saudi_phone_required'.tr();
    }
    if (!_regex.saudiPhone.hasMatch(value!)) {
      return 'saudi_phone_invalid'.tr();
    }
    return null;
  }

  /// ================= NUMBER =================
  static String? number(
    String? value, {
    bool allowNull = false,
    double min = double.negativeInfinity,
    double max = double.infinity,
  }) {
    if (!value.nullValidate()) {
      return allowNull ? null : 'validate_null'.tr();
    }

    final number = num.tryParse(value!);
    if (number == null) {
      return 'not_a_number'.tr();
    }

    if (number < min || number > max) {
      return "${'the_value_must_be'.tr()} $min , $max";
    }
    return null;
  }

  /// ================= EMPTY / NUll Value =================

  static String? requiredField(String? value, String filedName) {
    if (value == null || value.trim().isEmpty) {
      return 'validate_null'.tr(namedArgs: {"field": filedName});
    }
    return null;
  }

  /// ================= TERMS =================

  static String? requiredAcceptTerms(bool? value) {
    if (value == null) {
      return 'conditions_must_accept'.tr();
    }
    if (value != true) {
      return 'conditions_must_accept'.tr();
    }
    return null;
  }

  ///================== year ==========
  static String? validateYear(String? value) {
    if (value == null || value.isEmpty) {
      return "manufacture_year_required".tr();
    }

    final year = int.tryParse(value);
    if (year == null) {
      return "manufacture_year_number".tr();
    }

    final currentYear = DateTime.now().year;
    if (year < 1900 || year > currentYear) {
      return "manufacture_year_range".tr();
    }

    return null;
  }

  ///================== vehicle number ==========

  static String? validateSaudiPlate(String? value) {
    if (value == null || value.isEmpty) {
      return "vehicle_plate_required".tr();
    }

    if (RegExp(r'^[A-Zأ-ي]{3}\d{3}$').hasMatch(value)) {
      return "vehicle_plate_order_error".tr();
    }

    if (!_regex.saudiPlate.hasMatch(value)) {
      return "vehicle_plate_invalid".tr();
    }

    return null;
  }

  ///================== vehicle structure number ==========

  static String? validateSaudiVIN(String? value) {
    if (value == null || value.isEmpty) {
      return "vehicle_structure_required".tr();
    }

    if (value.length != 17) {
      return "vin_length_error".tr();
    }

    if (RegExp(r'[IOQ]').hasMatch(value)) {
      return "vin_invalid_chars".tr();
    }

    if (!RegExp(r'[A-Z]').hasMatch(value) || !RegExp(r'\d').hasMatch(value)) {
      return "vin_must_be_mixed".tr();
    }

    if (!_regex.saudiVin.hasMatch(value)) {
      return "vehicle_structure_invalid".tr();
    }

    return null;
  }

  ///================== vehicle doc number ==========

  static String? validateSaudiIstimara(String? value) {
    if (value == null || value.isEmpty) {
      return "istimara_required".tr();
    }

    if (!_regex.saudiIstimaraRegex.hasMatch(value)) {
      return "istimara_invalid".tr();
    }

    return null;
  }

  ///========= Iban Number =======
  static String? ibanNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // OPTIONAL
    }

    final iban = value.trim();

    if (iban.length < 15 || iban.length > 34) {
      return 'invalid_iban'.tr();
    }

    if (_regex.iban.hasMatch(iban)) {
      return 'invalid_iban'.tr();
    }

    return null;
  }


  /// ================= BANK ACCOUNT NUMBER =================
  static String? bankAccountNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // OPTIONAL
    }

    if (value.length < 3 || value.length > 150) {
      return 'invalid_bank_account_number'.tr();
    }

    return null;
  }


  /// ================= KSA =================
  static String? documentNumberKSA(String? value, String? type) {
    if (value == null || value.isEmpty) {
      return "required_field".tr();
    }

    switch (type) {
      case "national_id":
        if (!AppRegex.saudiNationalId.hasMatch(value)) {
          return "${"example".tr()}: 1234567890";
        }
        break;

      case "iqama_number":
        if (!AppRegex.saudiIqama.hasMatch(value)) {
          return "${"example".tr()}: 2123456789";
        }
        break;

      case "passport":
        if (!AppRegex.passport.hasMatch(value)) {
          return "invalid_passport".tr();
        }
        break;

      default:
        return "select_document_type".tr();
    }

    return null;
  }

  /// ================= bank account holder name =================

  static String? accountHolderName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // OPTIONAL
    }

    if (value == null || value.trim().isEmpty) {
      return 'validate_null'.tr(namedArgs: {"field": 'اسم صاحب الحساب'});
    }

    if (value.trim().length < 3 || value.trim().length > 150) {
      return 'name_length_invalid'.tr(); // ضيفها بالترجمة
    }

    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'name_only_letters'.tr();
    }

    return null;
  }


  static String? notBiggerThan(
    String? value,
    double maxValue, {
    bool allowNull = false,
  }) {
    final error = number(value, allowNull: allowNull);
    if (error != null) return error;

    if (num.parse(value!) > maxValue) {
      return "${'the_number_must\'t_be_bigger_than'.tr()} $maxValue";
    }
    return null;
  }

  static String? notSmallerThan(
    String? value,
    double minValue, {
    bool allowNull = false,
  }) {
    final error = number(value, allowNull: allowNull);
    if (error != null) return error;

    if (num.parse(value!) < minValue) {
      return "${'the_number_must_be_bigger_than'.tr()} $minValue";
    }
    return null;
  }
}

class AppRegex {
  /// Email
  final RegExp email = RegExp(
    r'^[\w-\.]+@([\w-]*\.)+[\w-]{2,4}$',
    caseSensitive: false,
  );

  /// Phone
  final RegExp phone = RegExp(r'^\d{10}$');
  final RegExp saudiPhone = RegExp(r'^(?:\+966|966|0)?5[0-9]{8}$');

  /// Numbers
  static final RegExp number = RegExp(r'^\d+$');

  /// Saudi IDs
  static final RegExp saudiNationalId = RegExp(r'^1\d{9}$');
  static final RegExp saudiIqama = RegExp(r'^2\d{9}$');

  /// Bank account (internal)
  final RegExp accountHolderName = RegExp(r'^[a-zA-Z\s]+$');
  final RegExp iban = RegExp(r'^[A-Z]{2}[0-9]{2}[A-Z0-9]{1,30}$');

  /// Passport
  static final RegExp passport = RegExp(r'^[A-Za-z0-9]{6,9}$');

  /// Password
  final RegExp upperCase = RegExp(r'[A-Z]');
  final RegExp lowerCase = RegExp(r'[a-z]');
  final RegExp digit = RegExp(r'[0-9]');
  final RegExp specialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]');

  ///saudi vehicles
  final RegExp saudiPlate = RegExp(r'^(\d{3}\s?[أ-ي]{3}|\d{3}\s?[A-Z]{3})$');
  final RegExp saudiVin = RegExp(r'^[A-HJ-NPR-Z0-9]{17}$');
  final RegExp saudiIstimaraRegex = RegExp(r'^\d{10}$');
}
