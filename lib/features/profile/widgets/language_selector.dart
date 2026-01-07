import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/features/profile/local_data/profile_data.dart';

class LanguageSelector extends ConsumerStatefulWidget {
  const LanguageSelector({super.key});

  @override
  ConsumerState<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends ConsumerState<LanguageSelector> {
  String? selectedCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentLocale = context.locale;

    selectedCode ??= currentLocale.languageCode;

    return SliverPadding(
      padding: const EdgeInsets.all(SpaceSizing.large16),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          ...languages.map(
            (lang) => _LanguageCard(
              language: lang,
              theme: theme,
              selected: selectedCode == lang.code,
              onTap: () => setState(() => selectedCode = lang.code),
            ),
          ),
          const SizedBox(height: SpaceSizing.small6),
          SizedBox(
            width: double.infinity,
            child: AppFilledButton(
              btnColor: theme.colorScheme.primary,
              textColor: theme.colorScheme.onPrimaryContainer,
              onPressed: () => _saveLanguage(context, ref),
              label: 'saveLanguage',
            ),
          ),
        ]),
      ),
    );
  }

  Future<void> _saveLanguage(BuildContext context, WidgetRef ref) async {
    if (selectedCode == null) return;

    final locale = Locale(selectedCode!);

    if (context.mounted) {
      await context.setLocale(locale);
    }

    if (context.mounted) {
      await Future.delayed(const Duration(milliseconds: 150));
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.language,
    required this.selected,
    required this.onTap,
    required this.theme,
  });

  final LanguageData language;
  final bool selected;
  final VoidCallback onTap;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final color = theme.colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const .symmetric(vertical: SpaceSizing.medium8),
        padding: const .all(SpaceSizing.large16),
        decoration: BoxDecoration(
          color: theme.colorScheme.onPrimaryContainer,
          borderRadius: .circular(SpaceSizing.small6),
          border: Border.all(
            color: selected
                ? color
                : theme.colorScheme.onSecondary.withValues(alpha: .3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: .circular(SpaceSizing.tiny2),
              child: SvgPicture.asset(
                language.flagAsset,
                width: SpaceSizing.xLarge30,
                height: SpaceSizing.xLarge30,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: SpaceSizing.large16),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    language.title,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: .w600,
                    ),
                  ),
                  const SizedBox(height: SpaceSizing.tiny2),
                  Text(
                    language.subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: .6),
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check, color: color, size: SpaceSizing.large22),
          ],
        ),
      ),
    );
  }
}
