// ignore_for_file: use_build_context_synchronously

import 'package:netwoek/durations/duration_manager.dart';
import 'package:netwoek/extensions/string_extension.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ValidateManager {
  static String? validateEmail(String? value, BuildContext context) {
    if (!value.nullValidate()) {
      return 'validate_null'.tr();
    } else if (!value.emailValidate()) {
      return 'email_error_message'.tr();
    } else {
      return null;
    }
  }

  static String? validatePhone(
    String? value,
    BuildContext context, [
    bool canTakeNull = false,
  ]) {
    num? phone = num.tryParse(
      canTakeNull
          ? (value == null || value.isEmpty ? "0" : value)
          : (value ?? ""),
    );
    if (!value.nullValidate() && (value?.isEmpty ?? true) && !canTakeNull) {
      return 'validate_null'.tr();
    } else if (phone == null) {
      return 'un_valid_phone_number'.tr();
    } else {
      return null;
    }
  }

  static String? validateConfirmPassword(
    String? value,
    String? value2,
    BuildContext context,
  ) {
    if (value.nullValidate() &&
        (value?.isNotEmpty ?? false) &&
        value2.nullValidate() &&
        (value2?.isNotEmpty ?? false)) {
      if (value == value2) {
        return null;
      }
      return 'enter identical values'.tr();
    } else {
      return 'validate_null'.tr();
    }
  }

  static String? validatePassword(String? value, BuildContext context) {
    if (!value.nullValidate() && (value?.isEmpty ?? true)) {
      return 'validate_null'.tr();
    } else if (value!.length < 6) {
      return 'password_short'.tr();
    } else {
      return null;
    }
  }

  static validateNumber(
    String? value,
    BuildContext context, [
    bool canTakeNull = false,
    double minimumValue = double.minPositive,
    double maximumValue = double.maxFinite,
  ]) {
    num? phone = num.tryParse(
      (value ?? "").isEmpty
          ? canTakeNull
                ? '0'
                : ''
          : value ?? "",
    );
    if (!value.nullValidate() && (value?.isEmpty ?? true)) {
      return canTakeNull ? null : 'validate_null'.tr();
    } else if (phone == null) {
      return 'not_a_number'.tr();
    } else if (phone < minimumValue || phone > maximumValue) {
      return "must be between $minimumValue and $maximumValue".tr();
    } else {
      return null;
    }
  }

  static validateNumbersNotBiggerThan(
    String? value,
    BuildContext context,
    double secondNumber, [
    bool canTakeNull = false,
    double minimumValue = double.negativeInfinity,
    double maximumValue = double.infinity,
  ]) {
    num? number = num.tryParse(
      (value ?? "").isEmpty
          ? canTakeNull
                ? '0'
                : ''
          : value ?? "",
    );
    if (!value.nullValidate() && (value?.isEmpty ?? true)) {
      return canTakeNull ? null : 'validate_null'.tr();
    } else if (number == null) {
      return 'not_a_number'.tr();
    } else if (number < minimumValue || number > maximumValue) {
      return "${'the_value_must_be'.tr()} $minimumValue , $maximumValue";
    } else if (number > secondNumber) {
      return "${'the_number_must\'t_be_bigger_than'.tr()} $secondNumber";
    } else {
      return null;
    }
  }

  static validateNumbersNotSmallerThan(
    String? value,
    BuildContext context,
    double secondNumber, [
    bool canTakeNull = false,
    double minimumValue = double.negativeInfinity,
    double maximumValue = double.infinity,
  ]) {
    num? number = num.tryParse(
      (value ?? "").isEmpty
          ? canTakeNull
                ? '0'
                : ''
          : value ?? "",
    );
    if (!value.nullValidate() && (value?.isEmpty ?? true)) {
      return canTakeNull ? null : 'validate_null'.tr();
    } else if (number == null) {
      return 'not_a_number'.tr();
    } else if (number < minimumValue || number > maximumValue) {
      return "${'the_value_must_be'.tr()} $minimumValue , $maximumValue";
    } else if (number < secondNumber) {
      return "${'the_number_must_be_bigger_than'.tr()} $secondNumber";
    } else {
      return null;
    }
  }
}
