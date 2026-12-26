class SignUpState {
  final String email;
  final String password;
  final String? passwordError;
  final String? emailError;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final String confirmPassword;
  final String? confirmPasswordError;

  const SignUpState({
    this.email = '',
    this.password = '',
    this.passwordError,
    this.emailError,
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.confirmPassword = '',
    this.confirmPasswordError,
  });

  SignUpState copyWith({
    String? email,
    String? password,
    Object? passwordError = _noChange,
    Object? emailError = _noChange,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    String? confirmPassword,
    Object? confirmPasswordError = _noChange,
  }) {
    return SignUpState(
      email: email ?? this.email,
      password: password ?? this.password,

      passwordError: passwordError == _noChange
          ? this.passwordError
          : passwordError as String?,

      emailError: emailError == _noChange
          ? this.emailError
          : emailError as String?,

      isPasswordVisible:
          isPasswordVisible ?? this.isPasswordVisible,

      isConfirmPasswordVisible:
          isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,

      confirmPassword:
          confirmPassword ?? this.confirmPassword,

      confirmPasswordError: confirmPasswordError == _noChange
          ? this.confirmPasswordError
          : confirmPasswordError as String?,
    );
  }
}

const _noChange = Object();