import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/routes.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/widgets/modal_related.dart';
import 'package:pawsy/features/auth/login/provider/login_provider.dart';
import 'package:pawsy/features/profile/local_data/profile_data.dart';
import 'package:pawsy/features/profile/widgets/modal_item.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

class LogoutButton extends ConsumerWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: .circular(SpaceSizing.medium8),
      ),
      child: ListTile(
        onTap: () => _showLogoutModal(context, ref),
        leading: Icon(Icons.logout_outlined, color: theme.colorScheme.error),
        title: Text(
          'signOut'.tr(),
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.error,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: SpaceSizing.large16,
          color: theme.colorScheme.error,
        ),
      ),
    );
  }

  void _showLogoutModal(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    WoltModalSheet.show(
      context: context,
      useRootNavigator: true,
      useSafeArea: true,
      pageListBuilder: (bottomSheetContext) => [
        SliverWoltModalSheetPage(
          backgroundColor: theme.colorScheme.onPrimaryContainer,
          surfaceTintColor: theme.colorScheme.onPrimaryContainer,
          trailingNavBarWidget: ModalPageAction(
            bottomSheetContext: bottomSheetContext,
          ),
          navBarHeight: SpaceSizing.xLarge24,
          mainContentSliversBuilder: (_) => [
            ModalItem(
              imgAsset: TextConstants.warningGif,
              data: const FavoriteItemData(
                icon: Icons.info_outline,
                title: 'signOutLeaving',
                subTitle: 'signOutConfirmation',
                primaryBtnText: 'signOut',
                secondaryBtnText: 'cancel',
              ),
              onPrimaryBtnPressed: () =>
                  _handlePrimaryButtonPressed(context, bottomSheetContext, ref),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _handlePrimaryButtonPressed(
    BuildContext context,
    BuildContext bottomSheetContext,
    WidgetRef ref,
  ) async {
    Navigator.of(bottomSheetContext, rootNavigator: true).pop();

    await ref.read(loginProvider.notifier).signOut();

    if (context.mounted) {
      context.go(AppRoutes.landing.path);
    }
  }
}
