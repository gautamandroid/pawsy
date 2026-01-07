import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/store/checkout/model/delivery_model.dart';
import 'package:pawsy/features/store/checkout/provider/checkout_provider.dart';
import 'package:pawsy/features/store/checkout/widgets/address_section.dart';

class DeliverySection extends ConsumerWidget {
  const DeliverySection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final deliveryAsync = ref.watch(deliveryAddressProvider);

    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Card(
          child: deliveryAsync.when(
            data: (delivery) {
              final hasAddress =
                  delivery != null &&
                  delivery.address.isNotEmpty &&
                  delivery.postalCode.isNotEmpty;

              return ListTile(
                leading: const Icon(Icons.location_on),
                onTap: () => _onEditAddress(context),
                title: Text(
                  delivery?.label.displayName.tr() ?? 'addAddress'.tr(),
                  style: textTheme.bodyLarge?.copyWith(fontWeight: .w600),
                ),
                subtitle: Text(
                  hasAddress
                      ? '${delivery.address}, ${delivery.postalCode}'
                      : 'tapToAddAddress'.tr(),
                  style: textTheme.bodyMedium,
                ),
                trailing: const Icon(Icons.chevron_right),
              );
            },
            loading: () => const _DeliveryLoading(),
            error: (error, stack) => _DeliveryError(ref: ref),
          ),
        ),
      ),
    );
  }

  void _onEditAddress(BuildContext context) {
    context.showWoltModalSheet(
      context: context,
      pages: [const AddressSection()],
    );
  }
}

class _DeliveryLoading extends StatelessWidget {
  const _DeliveryLoading();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircularProgressIndicator(),
      title: Text('loadingAddress'.tr()),
    );
  }
}

class _DeliveryError extends StatelessWidget {
  const _DeliveryError({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.error_outline),
      title: Text('errorLoadingAddress'.tr()),
      subtitle: Text('tapToRetry'.tr()),
      onTap: () => ref.invalidate(deliveryAddressProvider),
    );
  }
}
