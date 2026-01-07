import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/widgets/loading_heart.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/profile/favorite/favorites_screen.dart';
import 'package:pawsy/features/profile/local_data/profile_data.dart';
import 'package:pawsy/features/profile/order/order_screen.dart';
import 'package:pawsy/features/profile/widgets/edit_profile_form.dart';
import 'package:pawsy/features/profile/widgets/language_selector.dart';
import 'package:pawsy/features/profile/widgets/logout_button.dart';
import 'package:pawsy/features/profile/widgets/profile_card_section.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final profileSections = _buildProfileSections(context);
    final userAsync = ref.watch(currentUserProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.primary.withValues(alpha: .05),
      body: Column(
        children: [
          const _ProfileHeader(),
          _buildUserInfo(context, userAsync),
          const SizedBox(height: SpaceSizing.large16),
          Expanded(
            child: Container(
              width: .infinity,
              decoration: BoxDecoration(
                color: theme.colorScheme.onPrimaryContainer,
                borderRadius: const .only(
                  topLeft: .circular(SpaceSizing.xLarge24),
                  topRight: .circular(SpaceSizing.xLarge24),
                ),
              ),

              child: ListView.separated(
                padding: const .all(SpaceSizing.large16),
                itemCount: profileSections.length + 1,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: SpaceSizing.large16),
                itemBuilder: (context, index) {
                  if (index < profileSections.length) {
                    return ProfileCardSection(
                      section: profileSections[index],
                    ).appAnimate(index: index);
                  }

                  return const LogoutButton().appAnimate(index: index);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfo(BuildContext context, AsyncValue<User?> userAsync) {
    final theme = Theme.of(context);
    return userAsync.when(
      data: (user) {
        final displayName = _extractDisplayName(user);
        final email = user?.email ?? '';

        return Column(
          children: [
            if (displayName.isNotEmpty)
              Text(displayName, style: theme.textTheme.headlineSmall),
            Text(
              email,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: .6),
              ),
            ),
          ],
        );
      },
      loading: () => const SizedBox(
        height: SpaceSizing.xxLarge48,
        child: LoadingHeart(size: SpaceSizing.xLarge26),
      ),
      error: (error, _) => Text(
        'errorLoadingUser'.tr(),
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.error,
        ),
      ),
    );
  }

  String _extractDisplayName(User? user) {
    if (user?.userMetadata == null) return '';

    try {
      final name = user!.userMetadata!['full_name'];
      return (name is String) ? name : '';
    } catch (e) {
      return '';
    }
  }

  List<ProfileSection> _buildProfileSections(BuildContext context) {
    return [
      ProfileSection(
        title: 'account'.tr(),
        items: [
          ProfileMenuItem(
            title: 'editProfile'.tr(),
            icon: Icons.person_outlined,
            type: ProfileMenuItemType.navigation,
            onTap: () => _onEditProfileTap(context),
          ),
          ProfileMenuItem(
            title: 'favorites'.tr(),
            icon: Icons.favorite_border_outlined,
            type: ProfileMenuItemType.navigation,
            onTap: () => _showFavoriteScreen(context),
          ),
          ProfileMenuItem(
            title: 'orders'.tr(),
            icon: Icons.shopping_bag_outlined,
            type: ProfileMenuItemType.navigation,
            onTap: () => _showOrderScreen(context),
          ),
        ],
      ),
      ProfileSection(
        title: 'settings'.tr(),
        items: [
          ProfileMenuItem(
            title: 'language'.tr(),
            icon: Icons.language_outlined,
            type: ProfileMenuItemType.navigation,
            onTap: () => _onChangeLanguageTap(context),
          ),
          ProfileMenuItem(
            title: 'notifications'.tr(),
            icon: Icons.notifications_outlined,
            type: ProfileMenuItemType.switcher,
            switchValue: true,
            onSwitchChanged: (value) {},
          ),
          ProfileMenuItem(
            title: 'theme'.tr(),
            icon: Icons.palette_outlined,
            type: ProfileMenuItemType.switcher,
            switchValue: true,
            onSwitchChanged: (value) {},
          ),
        ],
      ),
    ];
  }

  void _onEditProfileTap(BuildContext context) {
    context.showWoltModalSheet(
      context: context,
      pages: [const EditProfileForm()],
    );
  }

  void _showFavoriteScreen(BuildContext context) {
    showGeneralDialog(
      context: context,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (_, _, _) => const FavoritesScreen(),
    );
  }

  void _showOrderScreen(BuildContext context) {
    showGeneralDialog(
      context: context,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (_, _, _) => const OrderScreen(),
    );
  }

  void _onChangeLanguageTap(BuildContext context) {
    context.showWoltModalSheet(
      context: context,
      pages: [const LanguageSelector()],
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: SpaceSizing.large16),
        SafeArea(
          child: Image.asset(
            TextConstants.dogProfile,
            fit: .contain,
            height: 120,
          ),
        ),
        const SizedBox(height: SpaceSizing.large16),
      ],
    );
  }
}
