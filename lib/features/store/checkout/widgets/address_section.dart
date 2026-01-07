import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pawsy/common/data/app_textform_field_model.dart';
import 'package:pawsy/common/extensions.dart';
import 'package:pawsy/common/spacing_constants.dart';
import 'package:pawsy/common/validators/validators.dart';
import 'package:pawsy/common/widgets/app_textform_field.dart';
import 'package:pawsy/common/widgets/modal_button_row.dart';
import 'package:pawsy/features/home/models/location_data.dart';
import 'package:pawsy/features/home/widgets/pet_dropdown_field.dart';
import 'package:pawsy/features/profile/provider/profile_provider.dart';
import 'package:pawsy/features/store/checkout/model/delivery_model.dart';
import 'package:pawsy/features/store/checkout/provider/checkout_provider.dart';

class AddressSection extends ConsumerStatefulWidget {
  const AddressSection({super.key});

  @override
  ConsumerState<AddressSection> createState() => _AddressSectionState();
}

class _AddressSectionState extends ConsumerState<AddressSection> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _addressController;
  late final TextEditingController _fullNameController;

  AddressLabel _selectedLabel = AddressLabel.home;
  String? _selectedPostalCode;

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController();
    _fullNameController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) => _initialize());
  }

  @override
  void dispose() {
    _addressController.dispose();
    _fullNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final deliveryAsync = ref.watch(deliveryAddressProvider);

    final currentAddress = deliveryAsync.maybeWhen(
      data: (address) => address,
      orElse: () => null,
    );

    return SliverPadding(
      padding: const .all(SpaceSizing.large16),
      sliver: SliverToBoxAdapter(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              LabeledTextFormField(
                model: AppTextformFieldModel(
                  label: 'nameLabel',
                  hintText: 'nameHintText',
                  controller: _fullNameController,
                  validator: (value) => value.required('nameLabel'),
                ),
              ),
              const SizedBox(height: SpaceSizing.small6),
              Text(
                'addressLabel'.tr(),
                style: theme.textTheme.bodyLarge?.copyWith(fontWeight: .w600),
              ),
              const SizedBox(height: SpaceSizing.small6),
              AppDropdownButton(
                label: 'addressLabel',
                items: AddressLabel.values
                    .map((e) => e.displayName.tr())
                    .toList(),
                selectedValue: _selectedLabel.displayName.tr(),
                onChanged: (value) {
                  setState(() {
                    _selectedLabel = AddressLabel.values.firstWhere(
                      (e) => e.displayName.tr() == value,
                    );
                  });
                },
              ),
              const SizedBox(height: SpaceSizing.medium8),
              LabeledTextFormField(
                model: AppTextformFieldModel(
                  label: 'address',
                  hintText: 'addressHintText',
                  controller: _addressController,
                  validator: (value) => value.required('address'),
                ),
              ),
              const SizedBox(height: SpaceSizing.medium8),
              AppDropdownField(
                label: 'postalCode',
                items: icelandPostCodes.map(_formatPostalCode).toList(),
                selectedValue: _selectedPostalCode ??
                    (currentAddress?.postalCode != null
                        ? _findPostalCodeDisplay(currentAddress!.postalCode)
                        : null),
                onChanged: (String? value) =>
                    setState(() => _selectedPostalCode = value),
                validator: (value) => value.validatePostalCode(value),
                dropdownTranslation: DropdownTranslation.noTranslate,
              ),
              ModalButtonRow(
                isLoading: deliveryAsync.isLoading,
                label: 'saveProfile',
                secondaryLabel: 'cancel',
                btnColor: theme.colorScheme.primary,
                onPressed: _handleSave,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _initialize() async {
    if (!mounted) return;

    try {
      final results = await Future.wait([
        ref.read(profileServiceProvider).fetchFullName(),
        ref.read(deliveryAddressProvider.future),
      ]);

      if (!mounted) return;

      final fullName = results[0] as String?;
      final address = results[1] as DeliveryModel?;

      if (fullName != null) {
        _fullNameController.text = fullName;
      }
      _populateFields(address);
    } catch (e) {
      debugPrint('Failed to initialize address section: $e');
    }
  }

  void _populateFields(DeliveryModel? address) {
    if (address == null) return;

    if (_addressController.text.isEmpty) {
      _addressController.text = address.address;
    }
    if (_selectedPostalCode == null && address.postalCode.isNotEmpty) {
      _selectedPostalCode = _findPostalCodeDisplay(address.postalCode);
    }
    _selectedLabel = address.label;
  }

  String? _findPostalCodeDisplay(String code) {
    final formattedCodes = icelandPostCodes.map(_formatPostalCode).toList();
    return formattedCodes.firstWhere(
      (item) => item.startsWith(code),
      orElse: () => code,
    );
  }

  String _formatPostalCode(LocationModel location) {
    return '${location.code} ${location.name}';
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    try {
      final postalCode = _extractPostalCode(_selectedPostalCode);

      final address = DeliveryModel(
        label: _selectedLabel,
        address: _addressController.text.trim(),
        postalCode: postalCode,
      );

      final fullName = _fullNameController.text.trim();

      await ref.read(deliveryAddressProvider.notifier).save(
            address,
            fullName: fullName.isNotEmpty ? fullName : null,
          );

      if (mounted) {
        context.showSnackBar('addressSavedSuccessfully'.tr());
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        context.showSnackBar('failedToSaveAddress'.tr(), isError: true);
      }
    }
  }

  String _extractPostalCode(String? displayValue) {
    return displayValue?.split(' ').first ?? '';
  }
}
