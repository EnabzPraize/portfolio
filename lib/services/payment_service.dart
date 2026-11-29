enum MockPaymentOutcome {
  success,
  failed,
}

class PaymentResult {
  final bool isSuccess;
  final String transactionReference;
  final String? errorMessage;
  final double amount;
  final DateTime timestamp;

  PaymentResult({
    required this.isSuccess,
    required this.transactionReference,
    this.errorMessage,
    required this.amount,
    required this.timestamp,
  });
}

abstract class PaymentService {
  Future<PaymentResult> processPayment({
    required double amount,
    required String userEmail,
    required String bookingReference,
    MockPaymentOutcome outcome = MockPaymentOutcome.success,
  });
  Future<bool> verifyPayment(String transactionReference);
}

class MockPaymentService implements PaymentService {
  @override
  Future<PaymentResult> processPayment({
    required double amount,
    required String userEmail,
    required String bookingReference,
    MockPaymentOutcome outcome = MockPaymentOutcome.success,
  }) async {
    // Simulate gateway network processing latency
    await Future.delayed(const Duration(milliseconds: 1500));

    if (outcome == MockPaymentOutcome.success) {
      return PaymentResult(
        isSuccess: true,
        transactionReference: 'FLW-TX-${DateTime.now().millisecondsSinceEpoch}',
        amount: amount,
        timestamp: DateTime.now(),
      );
    } else {
      return PaymentResult(
        isSuccess: false,
        transactionReference: 'FLW-FAILED-${DateTime.now().millisecondsSinceEpoch}',
        errorMessage: 'Card payment was declined by issuing bank. Please try another card or payment method.',
        amount: amount,
        timestamp: DateTime.now(),
      );
    }
  }

  @override
  Future<bool> verifyPayment(String transactionReference) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return !transactionReference.contains('FAILED');
  }
}
