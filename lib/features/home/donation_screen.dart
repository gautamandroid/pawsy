import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/buttons.dart';
import 'package:pawsy/common/widgets/modal_related.dart';
import 'package:pawsy/features/auth/provider/auth_state_provider.dart';
import 'package:pawsy/features/home/provider/donation_provider.dart';

class DonationScreen extends ConsumerStatefulWidget {
  const DonationScreen({super.key});

  @override
  ConsumerState<DonationScreen> createState() => _DonationScreenState();
}

class _DonationScreenState extends ConsumerState<DonationScreen> {
  final TextEditingController customAmountController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  int? selectedIndex;
  final List<int> amounts = [5, 10, 20, 50, 100];

  @override
  void dispose() {
    customAmountController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isAuthenticated = ref.watch(isAuthenticatedProvider);
    final donationState = ref.watch(donationProvider);
    final theme = Theme.of(context);

    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Form(
          key: _formKey,
          child: Column(
            spacing: SpaceSizing.tiny2,
            crossAxisAlignment: .stretch,
            children: [
              Icon(Icons.pets, size: 86, color: theme.colorScheme.primary),
              const SizedBox(height: SpaceSizing.large16),
              Text(
                '${'makeTailsWag'.tr()} 🐶',
                style: theme.textTheme.headlineSmall,
                textAlign: .center,
              ),
              Text(
                'donationTitle'.tr(),
                style: theme.textTheme.bodyLarge,
                textAlign: .center,
              ),
              const SizedBox(height: SpaceSizing.xLarge24),
              Text(
                'donationChooseAmount'.tr(),
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: SpaceSizing.small4),
              Wrap(
                spacing: SpaceSizing.medium8,
                children: List.generate(amounts.length, (index) {
                  return _AmountChip(
                    label: '\$${amounts[index]}',
                    selected: selectedIndex == index,
                    onSelected: (_) => setState(() => selectedIndex = index),
                  );
                }),
              ),
              const SizedBox(height: SpaceSizing.large20),
              LabeledTextFormField(
                model: AppTextformFieldModel(
                  label: 'donationCustomAmount',
                  controller: customAmountController,
                  hintText: 'donationCustomAmountHintText',
                  textInputType: TextInputType.number,
                  inputAction: .next,
                  validator: (value) =>
                      value.validateAmount(value, selectedIndex: selectedIndex),
                ),
              ),
              if (!isAuthenticated)
                LabeledTextFormField(
                  model: AppTextformFieldModel(
                    label: 'Email',
                    controller: emailController,
                    hintText: 'emailHintText',
                    textInputType: TextInputType.emailAddress,
                    inputAction: .done,
                    validator: (value) => value.validateEmail(),
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: AppFilledButton(
                  isLoading: donationState.isLoading,
                  btnColor: theme.colorScheme.primary,
                  textColor: theme.colorScheme.onPrimaryContainer,
                  label: 'donateWithLove',
                  onPressed: donationState.isLoading
                      ? null
                      : () => _onSubmit(context),
                ),
              ),
              const SizedBox(height: SpaceSizing.medium12),
              Text(
                '${'donationWithDifference'.tr()} 💛',
                style: theme.textTheme.bodyMedium,
                textAlign: .center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onSubmit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;

    double? donationAmount;
    if (selectedIndex != null) {
      donationAmount = amounts[selectedIndex!].toDouble();
    } else if (customAmountController.text.isNotEmpty) {
      donationAmount = double.tryParse(customAmountController.text);
    }

    if (donationAmount == null || donationAmount <= 0) {
      context.showSnackBar(
        'pleaseSelectOrEnterAValidAmount'.tr(),
        isError: true,
      );
      return;
    }

    final email = _getEmail();
    if (email.isEmpty) {
      context.showSnackBar('pleaseEnterYourEmail'.tr(), isError: true);
      return;
    }

    await ref
        .read(donationProvider.notifier)
        .donate(amount: donationAmount, email: email);

    final donationState = ref.read(donationProvider);
    if (donationState.hasError) {
      if (context.mounted) {
        context.showSnackBar(
          '${'failedToProcessDonation'.tr()}: ${donationState.error}',
          isError: true,
        );
      }
      return;
    }

    if (!context.mounted) return;
    context.pop();
    context.showWoltModalSheet(
      context: context,
      pages: [
        _DonationConfirmation(donationAmount: donationAmount, email: email),
      ],
    );
  }

  String _getEmail() {
    final userEmail = ref.read(currentUserEmailProvider);
    return userEmail ?? emailController.text.trim();
  }
}

class _DonationConfirmation extends StatelessWidget {
  const _DonationConfirmation({
    required this.donationAmount,
    required this.email,
  });

  final double? donationAmount;
  final String email;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              'thankYouForYourDonationTitle'.tr(),
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: SpaceSizing.small4),
            Text(
              'thankYouForYourDonationSubtitle'.tr(),
              style: theme.textTheme.bodyLarge,
            ),
            Divider(
              color: theme.colorScheme.onSurface.withValues(alpha: .2),
              thickness: 1,
            ),
            ModalSummaryRow(
              mainText: 'donationAmount',
              subText: '\$${donationAmount!.toStringAsFixed(2)}',
            ),
            const SizedBox(height: SpaceSizing.small4),
            ModalSummaryRow(
              mainText: 'donationDate',
              subText: DateFormat('d MMM yyyy').format(DateTime.now()),
            ),
            const SizedBox(height: SpaceSizing.small4),
            ModalSummaryRow(mainText: 'donorEmail', subText: email),
            const SizedBox(height: SpaceSizing.large16),
            SizedBox(
              width: double.infinity,
              child: AppFilledButton(
                btnColor: theme.colorScheme.primary,
                textColor: theme.colorScheme.onPrimaryContainer,
                label: 'goBackHome',
                onPressed: () => context.pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountChip extends StatelessWidget {
  const _AmountChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: theme.colorScheme.primary,
      backgroundColor: theme.colorScheme.onPrimaryContainer,
      checkmarkColor: theme.colorScheme.onPrimaryContainer,

      labelStyle: theme.textTheme.bodyMedium?.copyWith(
        color: selected
            ? theme.colorScheme.onPrimaryContainer
            : theme.colorScheme.onSurface,
      ),
      onSelected: onSelected,
    );
  }
}
