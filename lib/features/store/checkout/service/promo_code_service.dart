import 'package:easy_localization/easy_localization.dart';
import 'package:pawsy/features/store/checkout/model/promo_code_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PromoCodeService {
  PromoCodeService(this._client);

  final SupabaseClient _client;
  static const String _tableName = 'promocodes';
  static const String _usageTableName = 'promo_code_usage';

  Future<PromoCodeModel> validatePromoCode({
    required String code,
    required double orderTotal,
  }) async {
    final userId = _client.auth.currentUser?.id;
    final now = DateTime.now();

    final response = await _client
        .from(_tableName)
        .select()
        .eq('code', code.toUpperCase().trim())
        .eq('is_active', true)
        .maybeSingle();

    if (response == null) {
      throw Exception('promoCodeNotFound'.tr());
    }

    final promoCode = PromoCodeModel.fromJson(response);

    _validateDateAndUsage(promoCode, now);
    _validateMinimumOrder(promoCode, orderTotal);

    if (userId != null && promoCode.maxUsesPerUser > 0) {
      await _validateUserUsage(userId, promoCode.id, promoCode.maxUsesPerUser);
    }

    return promoCode;
  }

  void _validateDateAndUsage(PromoCodeModel promoCode, DateTime now) {
    if (now.isBefore(promoCode.validFrom)) {
      throw Exception('promoCodeIsNotYetValid'.tr());
    }
    if (now.isAfter(promoCode.validUntil)) {
      throw Exception('promoCodeHasExpired'.tr());
    }
    if (promoCode.maxUses != null &&
        promoCode.usesCount >= promoCode.maxUses!) {
      throw Exception('promoCodeHasReachedMaximumUses'.tr());
    }
  }

  void _validateMinimumOrder(PromoCodeModel promoCode, double orderTotal) {
    if (orderTotal < promoCode.minOrderAmount) {
      throw Exception(
        'promoCodeMinimumOrderNotMet'.tr(
          namedArgs: {'amount': promoCode.minOrderAmount.toStringAsFixed(2)},
        ),
      );
    }
  }

  Future<void> _validateUserUsage(
    String userId,
    String promoCodeId,
    int maxUsesPerUser,
  ) async {
    final usageCount = await _getUserUsageCount(
      userId: userId,
      promoCodeId: promoCodeId,
    );

    if (usageCount >= maxUsesPerUser) {
      throw Exception('promoCodeHasReachedMaximumUsesPerUser'.tr());
    }
  }

  /// Records promo code usage atomically with validation.
  /// This method uses a database function to prevent race conditions.
  Future<void> recordPromoCodeUsage({
    required String promoCodeId,
    required int orderId,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw AuthException('userNotAuthenticated'.tr());
    }

    final response = await _client.rpc(
      'record_promo_code_usage',
      params: {
        'p_user_id': userId,
        'p_promo_code_id': promoCodeId,
        'p_order_id': orderId,
      },
    );

    if (response != null && response is Map && response['error'] != null) {
      throw Exception(response['error'] as String);
    }
  }

  /// Validates and records promo code usage in a single atomic operation.
  /// Use this instead of separate validate + record calls to prevent race conditions.
  Future<PromoCodeModel> validateAndRecordPromoCode({
    required String code,
    required double orderTotal,
    required int orderId,
  }) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw AuthException('userNotAuthenticated'.tr());
    }

    try {
      final response = await _client.rpc(
        'validate_and_record_promo_code',
        params: {
          'p_code': code.toUpperCase().trim(),
          'p_user_id': userId,
          'p_order_total': orderTotal,
          'p_order_id': orderId,
        },
      );

      return PromoCodeModel.fromJson(response as Map<String, dynamic>);
    } on PostgrestException catch (e) {
      throw Exception(e.message.tr());
    }
  }

  Future<int> _getUserUsageCount({
    required String userId,
    required String promoCodeId,
  }) async {
    final response = await _client
        .from(_usageTableName)
        .select()
        .eq('user_id', userId)
        .eq('promo_code_id', promoCodeId)
        .count(CountOption.exact);

    return response.count;
  }
}
