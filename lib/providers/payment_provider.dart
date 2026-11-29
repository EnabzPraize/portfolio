import 'package:flutter/material.dart';
import '../services/payment_service.dart';

enum PaymentState {
  initial,
  processing,
  success,
  failed,
}

class PaymentProvider extends ChangeNotifier {
  final PaymentService _paymentService;

  PaymentState _state = PaymentState.initial;
  PaymentResult? _lastResult;
  String? _errorMessage;
  String _selectedMethod = 'Flutterwave (Card)';

  PaymentProvider({PaymentService? paymentService})
      : _paymentService = paymentService ?? MockPaymentService();

  PaymentState get state => _state;
  PaymentResult? get lastResult => _lastResult;
  String? get errorMessage => _errorMessage;
  String get selectedMethod => _selectedMethod;
  bool get isProcessing => _state == PaymentState.processing;

  void setSelectedMethod(String method) {
    _selectedMethod = method;
    notifyListeners();
  }

  Future<bool> processMockPayment({
    required double amount,
    required String userEmail,
    required String bookingReference,
    bool simulateFailure = false,
  }) async {
    _state = PaymentState.processing;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _paymentService.processPayment(
        amount: amount,
        userEmail: userEmail,
        bookingReference: bookingReference,
        outcome: simulateFailure ? MockPaymentOutcome.failed : MockPaymentOutcome.success,
      );

      _lastResult = result;

      if (result.isSuccess) {
        _state = PaymentState.success;
        notifyListeners();
        return true;
      } else {
        _state = PaymentState.failed;
        _errorMessage = result.errorMessage ?? 'Payment was unsuccessful.';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _state = PaymentState.failed;
      _errorMessage = 'An unexpected payment error occurred. Please try again.';
      notifyListeners();
      return false;
    }
  }

  void resetPayment() {
    _state = PaymentState.initial;
    _lastResult = null;
    _errorMessage = null;
    notifyListeners();
  }
}
