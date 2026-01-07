import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';

class PetCards extends StatelessWidget {
  const PetCards({
    super.key,
    required this.gender,
    required this.age,
    required this.weight,
  });

  final String gender;
  final String age;
  final String weight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      child: Card(
        child: Padding(
          padding: const .all(SpaceSizing.large16),
          child: IntrinsicHeight(
            child: Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                _PetCardItem(icon: Icons.male, title: gender),
                const VerticalDivider(),
                _PetCardItem(
                  icon: Icons.calendar_month,
                  title: '$age ${'years'.tr()}',
                ),
                const VerticalDivider(),
                _PetCardItem(
                  icon: Icons.access_time,
                  title: '$weight ${'kg'.tr()}',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PetCardItem extends StatelessWidget {
  const _PetCardItem({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: .center,
      mainAxisSize: .min,
      spacing: SpaceSizing.small4,
      children: [
        Icon(icon, size: SpaceSizing.xxLarge32),
        Text(
          title,
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: .w400,
            fontSize: SpaceSizing.large16,
          ),
        ),
      ],
    );
  }
}
