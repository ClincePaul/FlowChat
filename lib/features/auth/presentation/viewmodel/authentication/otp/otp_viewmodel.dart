import 'dart:async';

import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'otp_state.dart';

class OtpViewModel extends Notifier<OtpState> {
  Timer? _timer;

  @override
  OtpState build() {
    startTimer();

    ref.onDispose(() {
      _timer?.cancel();
    });

    return OtpState.initial();
  }

  void startTimer() {
  _timer?.cancel();

  state = OtpState.initial();

  _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
    if (state.secondsRemaining <= 1) {
      timer.cancel();

      state = state.copyWith(
        secondsRemaining: 0,
        canResend: true,
        errorMessage: 'auth_otp_expired',
         errorCount: state.errorCount + 1,
      );
      HapticUtils.error();
    } else {
      state = state.copyWith(
        secondsRemaining: state.secondsRemaining - 1,
      );
    }
  });
}

    void stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void resendOtp() {
    // 🔥 Call API here if needed
    startTimer();
  }

 
 bool verifyOtp(String otp) {
   if (state.secondsRemaining == 0) {
    state = state.copyWith(
      errorMessage: 'auth_otp_expired',
      errorCount: state.errorCount + 1,
    );
    return false;
  }

  // if (otp != _correctOtp) {
  //   state = state.copyWith(
  //     errorMessage: 'auth_otp_invalid',
  //   );
  //   return false;
  // }

  state = state.copyWith(clearError: true);
  return true;
}

void clearError() {
  state = state.copyWith(clearError: true);
}

}
