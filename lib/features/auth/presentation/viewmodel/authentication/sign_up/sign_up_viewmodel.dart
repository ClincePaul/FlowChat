import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/core/utils/validators.dart';
import 'sign_up_state.dart';

class SignUpViewModel extends Notifier<SignUpState> {
  @override
  SignUpState build() {
    return const SignUpState();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(
      isConfirmPasswordVisible: !state.isConfirmPasswordVisible,
    );
  }

  bool validate() {
    final emailError = Validators.validateEmail(state.email);

    final passwordError = _getPasswordError(
      password: state.password,
      confirmPassword: state.confirmPassword,
    );

    final confirmPasswordError = _getConfirmPasswordError(
      password: state.password,
      confirmPassword: state.confirmPassword,
      isValidating: true,
    );

    state = state.copyWith(
      emailError: emailError,
      passwordError: passwordError,
      confirmPasswordError: confirmPasswordError,
    );

    return emailError == null &&
        passwordError == null &&
        confirmPasswordError == null &&
        state.email.isNotEmpty &&
        state.password.isNotEmpty &&
        state.confirmPassword.isNotEmpty;
  }

  /// 📧 Email change
  void onEmailChanged(String value) {
    final error = Validators.validateEmail(value);

    state = state.copyWith(email: value, emailError: error);
  }

  void onPasswordChanged(String value) {
    state = state.copyWith(
      password: value,
      passwordError: _getPasswordError(
        password: value,
        confirmPassword: state.confirmPassword,
      ),
      confirmPasswordError: _getConfirmPasswordError(
        password: value,
        confirmPassword: state.confirmPassword,
        isValidating:
            state.confirmPasswordError != null && state.confirmPassword.isEmpty,
      ),
    );
  }

  /// Confirm password change
  void onConfirmPasswordChanged(String value) {
    state = state.copyWith(
      confirmPassword: value,
      passwordError: _getPasswordError(
        password: state.password,
        confirmPassword: value,
      ),
      confirmPasswordError: _getConfirmPasswordError(
        password: state.password,
        confirmPassword: value,
      ),
    );
  }

  String? _getPasswordError({
    required String password,
    required String confirmPassword,
  }) {
    final passwordError = Validators.validatepassword(password);

    // Password's own validation error has priority.
    if (passwordError != null) {
      return passwordError;
    }

    // Don't check mismatch until both fields have values.
    if (password.isEmpty || confirmPassword.isEmpty) {
      return null;
    }

    return null;
  }

  String? _getConfirmPasswordError({
    required String password,
    required String confirmPassword,
    bool isValidating = false,
  }) {
    if (confirmPassword.isEmpty) {
      return isValidating ? "auth_signup_password_mismatch" : null;
    }

    // Only check whether both passwords match.
    if (password != confirmPassword) {
      return "auth_signup_password_mismatch";
    }

    return null;
  }
}
