import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/spacing_constants.dart';

class LabeledTextFormField extends StatelessWidget {
  const LabeledTextFormField({super.key, required this.model});

  final AppTextformFieldModel model;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (model.label case final label?) ...[
          Text(
            label.tr(),
            style: textTheme.bodyLarge?.copyWith(fontWeight: .w600),
          ),
          const SizedBox(height: SpaceSizing.small6),
        ],
        AppTextformField(
          key: ValueKey(model.obscureText),
          model: model,
          onTap: model.onTap,
        ),
        const SizedBox(height: SpaceSizing.large16),
      ],
    );
  }
}

class AppTextformField extends StatelessWidget {
  const AppTextformField({super.key, required this.model, this.onTap});

  final AppTextformFieldModel model;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextFormField(
      onTap: onTap,
      autofocus: model.autoFocus,
      controller: model.controller,
      textInputAction: model.inputAction,
      keyboardType: model.textInputType,
      obscureText: model.obscureText,
      cursorColor: theme.colorScheme.primary,
      decoration: InputDecoration(
        hintText: model.hintText.tr(),
        hintStyle: theme.textTheme.bodyLarge?.copyWith(
          height: 3,
          fontWeight: .w400,
          color: theme.colorScheme.onSurface.withValues(alpha: .6),
        ),
        filled: true,
        fillColor: theme.colorScheme.onPrimaryContainer,
        prefix: model.prefixIcon != null
            ? null
            : const Padding(padding: .only(left: SpaceSizing.large16)),
        prefixIcon: model.prefixIcon,
        suffixIcon: model.suffixIcon,
        alignLabelWithHint: true,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: theme.colorScheme.onSurface.withValues(alpha: .2),
          ),
          borderRadius: .circular(6),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: theme.colorScheme.primary, width: 1.4),
          borderRadius: .circular(6),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: theme.colorScheme.error),
          borderRadius: .circular(6),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: theme.colorScheme.error, width: 1.4),
          borderRadius: .circular(6),
        ),
        contentPadding: EdgeInsets.zero,
      ),
      maxLines: model.maxLines,
      onChanged: model.onChanged,
      validator: model.validator,
    );
  }
}
