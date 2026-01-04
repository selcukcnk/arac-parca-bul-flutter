class PaymentService {
  // NOTE: This is a stub. Integrate Stripe or other providers for production.

  Future<bool> processCardPayment({required double amount, required String paymentMethodId}) async {
    // Implement real payment processing here (Stripe / server-side)
    await Future.delayed(const Duration(seconds: 1));
    return true; // mock success
  }
}