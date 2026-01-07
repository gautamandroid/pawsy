import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/widgets/modal_related.dart';
import 'package:pawsy/features/profile/favorite/favorite_screen.dart';
import 'package:pawsy/features/profile/favorite/local_data/favorite_tab_config.dart';
import 'package:pawsy/features/profile/favorite/provider/favorite_provider.dart';
import 'package:pawsy/features/profile/local_data/profile_data.dart';
import 'package:pawsy/features/profile/widgets/modal_item.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final configs = FavoriteTabConfig.all;

    return DefaultTabController(
      length: configs.length,
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text('favorites'.tr()),
            actions: [_DeleteButton(configs: configs)],
            bottom: TabBar(
              labelColor: theme.colorScheme.primary,
              unselectedLabelColor: theme.colorScheme.onSurface.withValues(
                alpha: .8,
              ),
              indicatorColor: theme.colorScheme.primary,
              dividerColor: Colors.transparent,
              tabs: configs
                  .map((config) => Tab(text: config.label.tr()))
                  .toList(),
            ),
          ),
          body: const TabBarView(
            physics: NeverScrollableScrollPhysics(),
            children: [FavoriteProductsScreen(), FavoritePetsScreen()],
          ),
        ),
      ),
    );
  }
}

class _DeleteButton extends ConsumerWidget {
  const _DeleteButton({required this.configs});

  final List<FavoriteTabConfig> configs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tabController = DefaultTabController.of(context);

    return AnimatedBuilder(
      animation: tabController,
      builder: (context, _) {
        final currentConfig = configs[tabController.index];
        final itemsAsync = ref.watch(currentConfig.itemsProvider);

        final hasFavorites = itemsAsync.maybeWhen(
          data: (items) => items.isNotEmpty,
          orElse: () => false,
        );

        if (!hasFavorites) return const SizedBox.shrink();

        return IconButton(
          icon: Icon(currentConfig.icon),
          onPressed: () => _showDeleteDialog(context, ref, currentConfig),
        );
      },
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    FavoriteTabConfig config,
  ) {
    final theme = Theme.of(context);

    WoltModalSheet.show(
      context: context,
      useRootNavigator: true,
      useSafeArea: true,
      pageListBuilder: (modalContext) => [
        SliverWoltModalSheetPage(
          backgroundColor: theme.colorScheme.onPrimaryContainer,
          surfaceTintColor: theme.colorScheme.onPrimaryContainer,
          trailingNavBarWidget: ModalPageAction(
            bottomSheetContext: modalContext,
          ),
          navBarHeight: SpaceSizing.xLarge24,
          mainContentSliversBuilder: (_) => [
            ModalItem(
              imgAsset: TextConstants.errorGif,
              data: FavoriteItemData(
                icon: config.icon,
                title: config.dialogTitle,
                subTitle: config.dialogSubtitle,
                primaryBtnText: 'remove',
                secondaryBtnText: 'keepFavorites',
                favoriteType: config.favoriteType,
              ),
              onPrimaryBtnPressed: () async {
                Navigator.of(modalContext, rootNavigator: true).pop();
                await _removeAllFavorites(context, ref, config);
              },
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _removeAllFavorites(
    BuildContext context,
    WidgetRef ref,
    FavoriteTabConfig config,
  ) async {
    try {
      final service = ref.read(favoritesServiceProvider);
      await service.removeAllFavorites(itemType: config.itemType);
      ref.invalidate(config.providerToInvalidate);
      if (context.mounted) {
        context.showSnackBar('favoritesRemoved'.tr());
      }
    } catch (e) {
      if (context.mounted) {
        context.showSnackBar('failedToRemoveFavorites'.tr(), isError: true);
      }
    }
  }
}
