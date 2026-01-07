import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/widgets/modal_button_row.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';

class ClearCartConfirmation extends ConsumerWidget {
  const ClearCartConfirmation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Column(
          spacing: SpaceSizing.tiny2,
          children: [
            Image.asset(TextConstants.errorGif, height: 160),
            Text(
              'deleteConfirmation'.tr(),
              style: theme.textTheme.headlineSmall,
            ),
            Text('deleteUndo'.tr(), style: theme.textTheme.bodyLarge),
            const SizedBox(height: SpaceSizing.large16),
            ModalButtonRow(
              label: 'deleteProducts',
              secondaryLabel: 'keepProducts',
              btnColor: theme.colorScheme.error,
              onPressed: () => _onDeleteProductsPressed(context, ref),
            ),
          ],
        ),
      ),
    );
  }

  void _onDeleteProductsPressed(BuildContext context, WidgetRef ref) async {
    await ref.read(cartNotifierProvider.notifier).clearCart();
    if (context.mounted) {
      Navigator.of(
        context,
        rootNavigator: true,
      ).popUntil((route) => route.isFirst);
    }
  }
}
