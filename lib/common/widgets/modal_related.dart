import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/store/cart/provider/cart_provider.dart';

class ModalPageButton extends StatelessWidget {
  const ModalPageButton({
    super.key,
    required this.price,
    required this.name,
    this.productId,
  });

  final String? productId;
  final double price;
  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverPadding(
      padding: const EdgeInsets.all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Consumer(
          builder: (context, ref, _) {
            final cartState = ref.watch(cartNotifierProvider);
            final isLoading = cartState.isLoading;

            return AppFilledButton(
              isLoading: isLoading,
              btnColor: theme.colorScheme.primary,
              textColor: theme.colorScheme.onPrimaryContainer,
              onPressed: isLoading
                  ? null
                  : () => _handleAddToCart(context, ref),
              label: 'addToCart',
            );
          },
        ),
      ),
    );
  }

  Future<void> _handleAddToCart(BuildContext context, WidgetRef ref) async {
    if (productId == null) {
      context.showSnackBar('itemNotAvailableInStore'.tr(), isError: true);
      return;
    }

    await ref.read(cartNotifierProvider.notifier).addItem(productId!, 1);

    if (context.mounted) {
      context.pop();
      context.showSnackBar('$name ${'snackBarItemAddedToCart'.tr()}');
    }
  }
}

class ModalPageImg extends StatelessWidget {
  const ModalPageImg({super.key, required this.imgUrl});

  final String imgUrl;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .all(SpaceSizing.large16),
      child: CachedNetworkImage(imageUrl: imgUrl, width: double.infinity),
    );
  }
}

class ModalPageAction extends StatelessWidget {
  const ModalPageAction({super.key, required this.bottomSheetContext});

  final BuildContext bottomSheetContext;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton(
      padding: const .all(SpaceSizing.large16),
      icon: Icon(
        Icons.close,
        color: theme.colorScheme.onSurface.withValues(alpha: .6),
      ),
      onPressed: Navigator.of(bottomSheetContext).pop,
    );
  }
}

class ModalPageInfo extends StatelessWidget {
  const ModalPageInfo({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SliverPadding(
      padding: const .symmetric(
        horizontal: SpaceSizing.large16,
        vertical: SpaceSizing.medium8,
      ),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: SpaceSizing.small4,
          children: [Text(description, style: textTheme.bodyLarge)],
        ),
      ),
    );
  }
}

class ModalPageTitle extends StatelessWidget {
  const ModalPageTitle({super.key, required this.name, required this.price});

  final String name;
  final double price;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text(name, style: theme.textTheme.headlineMedium),
          Text(
            '\$${price.toStringAsFixed(2)}',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: .4),
            ),
          ),
        ],
      ),
    );
  }
}

class ModalSummaryRow extends StatelessWidget {
  const ModalSummaryRow({
    super.key,
    required this.mainText,
    required this.subText,
  });

  final String mainText;
  final String subText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          mainText.tr(),
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: .6),
          ),
        ),
        Text(
          subText.tr(),
          style: theme.textTheme.bodyLarge?.copyWith(fontWeight: .w500),
        ),
      ],
    );
  }
}
