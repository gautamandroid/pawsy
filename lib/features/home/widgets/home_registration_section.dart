import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/home/local_data/extensions.dart';
import 'package:pawsy/features/home/widgets/forms/add_found_pet_form.dart';
import 'package:pawsy/features/home/widgets/forms/add_lost_pet_form.dart';
import 'package:pawsy/features/home/widgets/forms/add_new_pet_form.dart';
import 'package:pawsy/features/home/widgets/forms/add_volunteer.dart';

class HomeRegistrationsSection extends StatelessWidget {
  const HomeRegistrationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = RegistrationType.values
        .map(
          (type) => RegistrationItem(
            type: type,
            onTap: () =>
                showRegisterDescriptionModal(context: context, type: type),
          ),
        )
        .toList();

    return SliverList(
      delegate: SliverChildListDelegate([
        const SizedBox(height: SpaceSizing.xLarge24),
        const _RegistrationHeader(),
        const SizedBox(height: SpaceSizing.medium12),

        for (final item in items) ...[
          _FormCard(title: item.title, onTap: item.onTap),
        ],

        const SizedBox(height: SpaceSizing.medium8),
      ]),
    );
  }

  void showRegisterDescriptionModal({
    required BuildContext context,
    required RegistrationType type,
  }) {
    showGeneralDialog(
      context: context,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (_, _, _) {
        return switch (type) {
          RegistrationType.newPet => const AddNewPetForm(),
          RegistrationType.lostPet => const AddLostPetForm(),
          RegistrationType.foundPet => const AddFoundPetForm(),
          RegistrationType.volunteer => const AddVolunteerForm(),
        };
      },
    );
  }
}

class _RegistrationHeader extends StatelessWidget {
  const _RegistrationHeader();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const .symmetric(horizontal: 16),
      child: Text('registrations'.tr(), style: textTheme.headlineMedium),
    );
  }
}

class _FormCard extends StatelessWidget {
  const _FormCard({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Padding(
          padding: const .symmetric(horizontal: SpaceSizing.large16),
          child: Material(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: .circular(SpaceSizing.medium8),
              side: BorderSide(
                width: 1,
                color: theme.colorScheme.onSurface.withValues(alpha: .2),
              ),
            ),
            child: ListTile(
              tileColor: theme.colorScheme.onPrimaryContainer,
              title: Text(title.tr(), style: theme.textTheme.bodyLarge),
              leading: Icon(
                Icons.pets_outlined,
                color: theme.colorScheme.primary,
              ),
              trailing: Icon(
                Icons.arrow_forward,
                size: SpaceSizing.xLarge24,
                color: theme.colorScheme.onSurface.withValues(alpha: .4),
              ),
              onTap: onTap,
            ),
          ),
        ),
        const SizedBox(height: SpaceSizing.large16),
      ],
    );
  }
}
