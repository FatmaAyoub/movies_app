import 'package:easy_localization/easy_localization.dart';
import 'package:movies_app/core/resources/strings_manager.dart';

abstract final class Validators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return StringsManager.errorRequired.tr();
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return StringsManager.errorRequired.tr();
    }
    final regex = RegExp(r'^[\w.+-]+@([\w-]+\.)+[\w-]{2,}$');
    return regex.hasMatch(value.trim())
        ? null
        : StringsManager.errorInvalidEmail.tr();
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return StringsManager.errorRequired.tr();
    }
    final valid = value.length >= 8 &&
        RegExp(r'[A-Za-z]').hasMatch(value) &&
        RegExp(r'\d').hasMatch(value);
    return valid ? null : StringsManager.errorPasswordInvalid.tr();
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return StringsManager.errorRequired.tr();
    }
    return value == password ? null : StringsManager.errorPasswordsNotMatch.tr();
  }

 
  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return StringsManager.errorRequired.tr();
    }
    final regex = RegExp(r'^01[0125]\d{8}$');
    return regex.hasMatch(value.trim())
        ? null
        : StringsManager.errorInvalidPhone.tr();
  }
}