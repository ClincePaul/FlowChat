import 'package:flowchat/features/auth/presentation/viewmodel/authentication/sign_in/sign_in_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flowchat/core/utils/validators.dart';

class SignInViewModel extends Notifier<SignInState> {
  @override
  SignInState build() {
    return const SignInState();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  void toggleRememberMe() {
    state = state.copyWith(rememberMe: !state.rememberMe);
  }

  // bool validate() {
  //   final emailError = Validators.validateEmail(state.email);

  //   final passwordError = _getPasswordError(state.password);

  //   state = state.copyWith(
  //     emailError: emailError,
  //     passwordError: passwordError,
  //   );

  //   return emailError == null && passwordError == null;
  // }

  bool validate() {
    final emailError = Validators.validateEmail(state.email);
    final passwordError = _getPasswordError(state.password);

    state = state.copyWith(
      emailError: emailError,
      passwordError: passwordError,
    );

    return emailError == null && passwordError == null;
  }

  void onEmailChanged(String value) {
    state = state.copyWith(
      email: value,
      emailError: Validators.validateEmail(value),
    );
  }

  void onPasswordChanged(String value) {
    state = state.copyWith(
      password: value,
      passwordError: _getPasswordError(value),
    );
  }

  String? _getPasswordError(String password) {
    if (password.isEmpty) {
      return 'error_password_empty';
    }

    return null;
  }

  void reset() {
    state = const SignInState();
  }
}
