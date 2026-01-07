import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';

class StoreSearchBar extends StatelessWidget {
  const StoreSearchBar({
    super.key,
    required this.controller,
    this.readOnly = false,
    this.onTap,
  });

  final TextEditingController controller;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasText = controller.text.isNotEmpty;

    return SliverPadding(
      padding: const .symmetric(horizontal: SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: AppTextformField(
          onTap: onTap,
          model: AppTextformFieldModel(
            controller: controller,
            readOnly: readOnly,
            hintText: 'searchProducts'.tr(),
            prefixIcon: const Icon(Icons.search_outlined),
            suffixIcon: hasText && !readOnly
                ? GestureDetector(
                    onTap: controller.clear,
                    child: Icon(
                      Icons.close,
                      color: theme.colorScheme.onSurface.withValues(alpha: .4),
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
