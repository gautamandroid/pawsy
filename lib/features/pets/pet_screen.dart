import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/text_constants.dart';
import 'package:pawsy/common/widgets/sliver_gap.dart';
import 'package:pawsy/features/pets/models/pet_model.dart';
import 'package:pawsy/features/pets/widgets/pet_category_list.dart';
import 'package:pawsy/features/pets/widgets/pet_list.dart';

class PetsScreen extends StatefulWidget {
  const PetsScreen({super.key});

  @override
  State<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends State<PetsScreen> {
  PetCategory selectedCategory = PetCategory.dogs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const .all(SpaceSizing.medium8),
          child: Image.asset(
            TextConstants.logo,
            width: SpaceSizing.xxLarge40,
            height: SpaceSizing.xxLarge40,
            fit: .contain,
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          const SliverGap(height: SpaceSizing.xxLarge32),
          PetCategoriesList(
            selectedCategory: selectedCategory,
            onCategorySelected: (category) =>
                setState(() => selectedCategory = category),
          ),
          const SliverGap(height: SpaceSizing.xLarge24),
          PetList(selectedCategory: selectedCategory),
          const SliverGap(height: SpaceSizing.xLarge24),
        ],
      ),
    );
  }

  void selectCategory(PetCategory category) =>
      setState(() => selectedCategory = category);
}
