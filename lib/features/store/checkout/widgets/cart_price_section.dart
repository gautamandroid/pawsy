import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/features/store/checkout/widgets/summary_section_bar.dart';

class CartPriceSection extends StatelessWidget {
  const CartPriceSection({
    super.key,
    required this.label,
    required this.amount,
    this.type = PriceRowType.regular,
  });

  final String label;
  final double amount;
  final PriceRowType type;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    switch (type) {
      case PriceRowType.total:
        return _buildTotalRow(theme);
      case PriceRowType.discount:
        return _buildDiscountRow(theme);
      case PriceRowType.regular:
        return _buildRegularRow(theme);
    }
  }

  Widget _buildTotalRow(ThemeData theme) {
    return Column(
      children: [
        Divider(
          color: theme.colorScheme.onSurface.withValues(alpha: .2),
          thickness: 1,
        ),
        _buildRow(
          theme: theme,
          labelStyle: theme.textTheme.headlineSmall?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
          amountStyle: theme.textTheme.headlineSmall?.copyWith(
            color: theme.colorScheme.onSurface,
          ),
          prefix: '',
        ),
      ],
    );
  }

  Widget _buildDiscountRow(ThemeData theme) {
    return Padding(
      padding: const .symmetric(vertical: SpaceSizing.small4),
      child: _buildRow(
        theme: theme,
        labelStyle: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: .w400,
          color: theme.colorScheme.onSurface.withValues(alpha: .6),
        ),
        amountStyle: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: .w500,
          color: theme.colorScheme.secondaryContainer,
        ),
        prefix: '-',
      ),
    );
  }

  Widget _buildRegularRow(ThemeData theme) {
    return Padding(
      padding: const .symmetric(vertical: SpaceSizing.small4),
      child: _buildRow(
        theme: theme,
        labelStyle: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: .w400,
          color: theme.colorScheme.onSurface.withValues(alpha: .6),
        ),
        amountStyle: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: .w500,
          color: theme.colorScheme.onSurface,
        ),
        prefix: '',
      ),
    );
  }

  Widget _buildRow({
    required ThemeData theme,
    required TextStyle? labelStyle,
    required TextStyle? amountStyle,
    required String prefix,
  }) {
    final amountText = '$prefix\$${amount.toStringAsFixed(2)}';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label.tr(), style: labelStyle),
        Text(amountText.tr(), style: amountStyle),
      ],
    );
  }
}
