import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/profile/favorite/local_data/extensions.dart';

class PetCard extends StatelessWidget {
  const PetCard({super.key, required this.pet, required this.onTap});

  final PetModel pet;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        borderRadius: .circular(SpaceSizing.medium8),
        onTap: onTap,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const .only(
                topLeft: .circular(SpaceSizing.medium8),
                bottomLeft: .circular(SpaceSizing.medium8),
              ),
              child: CachedNetworkImage(
                imageUrl: pet.imgUrl,
                width: 120,
                height: 120,
                fit: .cover,
              ),
            ),
            const SizedBox(width: SpaceSizing.medium12),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(pet.name, style: textTheme.headlineMedium),
                  Text(
                    pet.breed,
                    style: textTheme.bodyLarge?.copyWith(
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: SpaceSizing.medium8),
                  Row(
                    children: [
                      const Icon(Icons.pets, size: 16, color: Colors.grey),
                      const SizedBox(width: SpaceSizing.small4),
                      Text(
                        '${pet.age} ${'years'.tr()}',
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(width: SpaceSizing.medium12),
                      Icon(
                        pet.gender == PetGender.male
                            ? Icons.male
                            : Icons.female,
                        size: SpaceSizing.xLarge26,
                        color: Colors.grey,
                      ),
                      Text(pet.gender.displayName.tr(), style: textTheme.bodyMedium),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
