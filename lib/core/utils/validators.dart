import 'package:flowchat/core/constants/regex_patterns.dart';

class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "error_email_empty";
    }

    final regex = RegExp(RegexPatterns.email);

    if (!regex.hasMatch(value)) {
      return "error_invalid_email";
    }

    return null; // valid
  }

  static String? validatepassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "error_password_empty";
    }

    if (value.length < 5) {
      return "error_password_short";
    }
    if (value.length > 30) {
      return "error_password_long";
    }
    if (!RegexPatterns.uppercaseLetter.hasMatch(value)) {
      return "error_password_uppercase";
    }
    if (!RegexPatterns.specialCharacter.hasMatch(value)) {
      return "error_password_special";
    }

    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "error_name_empty";
    }

    if (value.trim().length < 3) {
      return "error_name_short";
    }

    return null;
  }
}
