import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/loading_heart.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';
import 'package:pawsy/features/store/checkout/provider/promo_code_provider.dart';

class PromoCodeInput extends ConsumerStatefulWidget {
  const PromoCodeInput({super.key});

  @override
  ConsumerState<PromoCodeInput> createState() => _PromoCodeInputState();
}

class _PromoCodeInputState extends ConsumerState<PromoCodeInput> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final promoState = ref.watch(appliedPromoCodeProvider);
    final hasPromoCode = promoState.hasPromoCode;
    final isLoading = promoState.isLoading;

    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Container(
              height: 50,
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.colorScheme.onSurface.withValues(alpha: .2),
                ),
                borderRadius: .circular(SpaceSizing.small6),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      enabled: !hasPromoCode && !isLoading,
                      decoration: InputDecoration(
                        hintText: hasPromoCode
                            ? promoState.promoCode?.code
                            : 'promoCode'.tr(),
                        hintStyle: theme.textTheme.bodyLarge?.copyWith(
                          fontWeight: .w400,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: .6,
                          ),
                        ),
                        border: InputBorder.none,
                        contentPadding: const .symmetric(
                          horizontal: SpaceSizing.medium12,
                        ),
                      ),
                      onSubmitted: (_) => _applyPromoCode(),
                    ),
                  ),
                  Container(
                    width: 1,
                    height: double.infinity,
                    color: theme.colorScheme.onSurface.withValues(alpha: .2),
                  ),
                  if (hasPromoCode)
                    _PromoButton(
                      foregroundColor: theme.colorScheme.error,
                      onPressed: isLoading ? null : _removePromoCode,
                      widget: Text(
                        'remove'.tr(),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                          fontWeight: .w500,
                        ),
                      ),
                    )
                  else
                    _PromoButton(
                      foregroundColor: theme.colorScheme.primary,
                      onPressed: isLoading ? null : _applyPromoCode,
                      widget: isLoading
                          ? const LoadingHeart(size: 20)
                          : Text(
                              'apply'.tr(),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: .w600,
                              ),
                            ),
                    ),
                ],
              ),
            ),
            if (promoState.errorMessage != null)
              _PromoCodeError(error: promoState.errorMessage!),
          ],
        ),
      ),
    );
  }

  Future<void> _applyPromoCode() async {
    final code = _controller.text.trim();
    if (code.isEmpty) return;

    final subtotal = ref.read(cartTotalPriceProvider);
    await ref
        .read(appliedPromoCodeProvider.notifier)
        .applyPromoCode(code: code, orderTotal: subtotal);

    final promoState = ref.read(appliedPromoCodeProvider);

    if (!mounted) return;

    if (promoState.hasPromoCode) {
      context.showSnackBar('promoCodeAppliedSuccessfully'.tr());
      _controller.clear();
    } else if (promoState.hasError) {
      context.showSnackBar(promoState.errorMessage!, isError: true);
    }
  }

  void _removePromoCode() {
    ref.read(appliedPromoCodeProvider.notifier).clearPromoCode();
    _controller.clear();
    context.showSnackBar('promoCodeRemoved'.tr());
  }
}

class _PromoButton extends StatelessWidget {
  const _PromoButton({
    required this.widget,
    required this.foregroundColor,
    required this.onPressed,
  });

  final Widget widget;
  final Color foregroundColor;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: const .symmetric(horizontal: SpaceSizing.large16),
        foregroundColor: foregroundColor,
      ),
      child: widget,
    );
  }
}

class _PromoCodeError extends StatelessWidget {
  const _PromoCodeError({required this.error});

  final String error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const .only(
        top: SpaceSizing.medium8,
        left: SpaceSizing.medium12,
      ),
      child: Text(
        error,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.error,
        ),
      ),
    );
  }
}
