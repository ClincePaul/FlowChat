class SignInState {
  final String email;
  final String password;
  final String? emailError;
  final String? passwordError;
  final bool isPasswordVisible;
  final bool rememberMe;

  const SignInState({
    this.email = '',
    this.password = '',
    this.emailError,
    this.passwordError,
    this.isPasswordVisible = false,
    this.rememberMe = false,
  });

  SignInState copyWith({
    String? email,
    String? password,
    Object? emailError = _noChange,
    Object? passwordError = _noChange,
    bool? isPasswordVisible,
    bool? rememberMe,
  }) {
    return SignInState(
      email: email ?? this.email,
      password: password ?? this.password,
      emailError: emailError == _noChange
          ? this.emailError
          : emailError as String?,
      passwordError: passwordError == _noChange
          ? this.passwordError
          : passwordError as String?,
      isPasswordVisible:
          isPasswordVisible ?? this.isPasswordVisible,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }
}

const _noChange = Object();