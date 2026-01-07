import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/features/store/checkout/model/promo_code_model.dart';
import 'package:pawsy/features/store/checkout/service/promo_code_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final promoCodeServiceProvider = Provider<PromoCodeService>((ref) {
  final supabase = Supabase.instance.client;
  return PromoCodeService(supabase);
});

final appliedPromoCodeProvider =
    NotifierProvider<AppliedPromoCodeNotifier, PromoCodeState>(
      AppliedPromoCodeNotifier.new,
    );

class PromoCodeState {
  final PromoCodeModel? promoCode;
  final double discountAmount;
  final String? errorMessage;
  final bool isLoading;

  const PromoCodeState({
    this.promoCode,
    this.discountAmount = 0,
    this.errorMessage,
    this.isLoading = false,
  });

  PromoCodeState copyWith({
    PromoCodeModel? promoCode,
    double? discountAmount,
    String? errorMessage,
    bool? isLoading,
    bool clearPromoCode = false,
    bool clearError = false,
  }) {
    return PromoCodeState(
      promoCode: clearPromoCode ? null : promoCode ?? this.promoCode,
      discountAmount: discountAmount ?? this.discountAmount,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  bool get hasPromoCode => promoCode != null;
  bool get hasError => errorMessage != null;
}

class AppliedPromoCodeNotifier extends Notifier<PromoCodeState> {
  @override
  PromoCodeState build() => const PromoCodeState();

  Future<void> applyPromoCode({
    required String code,
    required double orderTotal,
  }) async {
    if (code.trim().isEmpty) {
      state = state.copyWith(
        errorMessage: 'pleaseEnterAPromoCode'.tr(),
        clearError: false,
      );
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final service = ref.read(promoCodeServiceProvider);
      final promoCode = await service.validatePromoCode(
        code: code,
        orderTotal: orderTotal,
      );

      final discountAmount = promoCode.calculateDiscount(orderTotal);

      state = PromoCodeState(
        promoCode: promoCode,
        discountAmount: discountAmount,
      );
    } catch (e) {
      state = PromoCodeState(errorMessage: _extractErrorMessage(e));
    }
  }

  void clearPromoCode() {
    state = const PromoCodeState();
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }

  void updateDiscount(double orderTotal) {
    final promoCode = state.promoCode;
    if (promoCode != null) {
      final discountAmount = promoCode.calculateDiscount(orderTotal);
      state = state.copyWith(discountAmount: discountAmount);
    }
  }

  String _extractErrorMessage(Object error) {
    final message = error.toString();
    if (message.startsWith('exceptionPrefix'.tr())) {
      return message.replaceFirst('exceptionPrefix'.tr(), '');
    }
    return message;
  }
}
