
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SignUpStep { login, email, otp, profile }

class SignUpStepViewModel extends Notifier<SignUpStep> {
  @override
  SignUpStep build() {
    return SignUpStep.email;
  }

  /// ➡️ Go to OTP
  void goToOtp() {
    state = SignUpStep.otp;
  }

   void goToLogin() {
    state = SignUpStep.login;
  }

  /// ➡️ Go to Profile
  void goToProfile() {
    state = SignUpStep.profile;
  }

  /// ⬅️ Back navigation
  void back() {
    if (state == SignUpStep.otp) {
      state = SignUpStep.email;
    } else if (state == SignUpStep.profile) {
      state = SignUpStep.email; // ✅ FIXED (better UX)
    } else if (state == SignUpStep.login) {
      state = SignUpStep.email;
    }
  }

  /// 🔄 Reset flow
  void reset() {
    state = SignUpStep.email;
  }
}