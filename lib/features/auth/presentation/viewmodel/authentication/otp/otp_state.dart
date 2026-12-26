class OtpState {
  final int secondsRemaining;
  final bool canResend;
  final String? errorMessage;
  final int errorCount;

  const OtpState({
    required this.secondsRemaining,
    required this.canResend,
    this.errorMessage,
    this.errorCount = 0,
  });

  factory OtpState.initial() {
    return const OtpState(
      secondsRemaining: 60,
      canResend: false,
    );
  }

  OtpState copyWith({
    int? secondsRemaining,
    bool? canResend,
    String? errorMessage,
    bool clearError = false,
    int? errorCount,
  }) {
    return OtpState(
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      canResend: canResend ?? this.canResend,
       errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
       errorCount: errorCount ?? this.errorCount,
    );
  }
}

