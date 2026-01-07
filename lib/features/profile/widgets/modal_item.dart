import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/modal_button_row.dart';
import 'package:pawsy/features/profile/local_data/profile_data.dart';

class ModalItem extends StatelessWidget {
  const ModalItem({
    super.key,
    required this.data,
    this.onPrimaryBtnPressed,
    required this.imgAsset,
  });

  final FavoriteItemData data;
  final FutureOr<void> Function()? onPrimaryBtnPressed;
  final String imgAsset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Column(
          spacing: SpaceSizing.tiny2,
          children: [
            Image.asset(imgAsset, height: 160),
            Text(data.title.tr(), style: theme.textTheme.headlineSmall),
            Text(
              data.subTitle.tr(),
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: SpaceSizing.large16),
            ModalButtonRow(
              label: data.primaryBtnText,
              secondaryLabel: data.secondaryBtnText,
              btnColor: theme.colorScheme.error,
              onPressed: () async {
                if (onPrimaryBtnPressed != null) {
                  await onPrimaryBtnPressed!();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
