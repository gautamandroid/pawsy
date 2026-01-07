import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:pawsy/features/store/checkout/model/checkout_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CheckoutService {
  CheckoutService(this._client);

  final SupabaseClient _client;
  static const String _tableName = 'orders';

  String? get _userId => _client.auth.currentUser?.id;
  bool get _isAuthenticated => _userId != null;
  bool get isAuthenticated => _isAuthenticated;

  Future<CheckoutModel> createOrder(CheckoutModel order) async {
    if (!_isAuthenticated) {
      throw AuthException('noAuthenticatedUserFound'.tr());
    }

    if (order.products.isEmpty) {
      throw Exception('Cannot create order with no products');
    }

    final orderNumber = _generateOrderNumber();

    final orderData = {
      'user_id': _userId,
      'order_number': orderNumber,
      'order_placed_date': order.orderPlacedDate.toIso8601String(),
      'total': order.total,
      'products': order.products.map((p) => p.toJson()).toList(),
      'delivery_address': order.deliveryAddress.toJson(),
      'payment_method': 'creditCard',
      if (order.promoCodeId != null) 'promo_code_id': order.promoCodeId,
      'discount_amount': order.discountAmount,
    };

    final response = await _client
        .from(_tableName)
        .insert(orderData)
        .select()
        .single();

    return CheckoutModel.fromJson(response);
  }

  Future<List<CheckoutModel>> fetchOrders() async {
    if (!_isAuthenticated) {
      throw AuthException('noAuthenticatedUserFound'.tr());
    }

    final response = await _client
        .from(_tableName)
        .select()
        .eq('user_id', _userId!)
        .order('order_placed_date', ascending: false);

    return (response as List)
        .map((json) => CheckoutModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  String _generateOrderNumber() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = (timestamp % 100000).toString().padLeft(5, '0');
    return 'ORD-$random';
  }

  Future<String?> createPaymentIntent(double amount, String currency) async {
    final response = await _client.functions.invoke(
      'create-payment-intent',
      body: {'amount': amount, 'currency': currency},
    );

    if (response.status == 200 && response.data != null) {
      final data = response.data as Map<String, dynamic>;
      return data['clientSecret'] as String?;
    }

    final error = response.data?['error'] ?? 'Failed to create payment intent';
    throw Exception(error);
  }

  /// Confirms payment using Stripe Payment Sheet
  /// Returns true if payment was successful, false if cancelled
  Future<bool> confirmPayment(double amount, String currency) async {
    try {
      final clientSecret = await createPaymentIntent(amount, currency);
      if (clientSecret == null) {
        throw Exception('Failed to get payment intent client secret');
      }

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Pawsy',
          style: ThemeMode.system,
        ),
      );

      await Stripe.instance.presentPaymentSheet();
      return true;
    } on StripeException catch (e) {
      final errorMessage = e.error.message?.toLowerCase() ?? '';
      if (errorMessage.contains('cancel') ||
          errorMessage.contains('user cancelled')) {
        return false;
      }
      rethrow;
    }
  }

  Future<CheckoutModel?> processPaymentAndCreateOrder(
    CheckoutModel order,
  ) async {
    final paymentSuccess = await confirmPayment(order.total, 'usd');

    if (!paymentSuccess) {
      return null;
    }

    return await createOrder(order);
  }
}
