class SentEmailCode {
  const SentEmailCode({
    required this.email,
    required this.ticket,
    required this.signUp,
    required this.resendAvailableAt,
  });

  final String email;
  final String ticket;
  final bool signUp;
  final DateTime resendAvailableAt;
}
