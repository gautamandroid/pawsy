import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddPetStepperState {
  final int activeStep;
  final String? selectedPetCategory;
  final String? selectedPetGender;
  final String? selectedPetAge;
  final String? selectedLocation;
  final File? selectedImage;
  final Set<String> selectedCharacteristics;

  const AddPetStepperState({
    this.activeStep = 0,
    this.selectedPetCategory,
    this.selectedPetGender,
    this.selectedPetAge,
    this.selectedLocation,
    this.selectedImage,
    this.selectedCharacteristics = const {},
  });

  AddPetStepperState copyWith({
    int? activeStep,
    String? selectedPetCategory,
    String? selectedPetGender,
    String? selectedPetAge,
    String? selectedLocation,
    File? selectedImage,
    Set<String>? selectedCharacteristics,
  }) {
    return AddPetStepperState(
      activeStep: activeStep ?? this.activeStep,
      selectedPetCategory: selectedPetCategory ?? this.selectedPetCategory,
      selectedPetGender: selectedPetGender ?? this.selectedPetGender,
      selectedPetAge: selectedPetAge ?? this.selectedPetAge,
      selectedLocation: selectedLocation ?? this.selectedLocation,
      selectedImage: selectedImage ?? this.selectedImage,
      selectedCharacteristics:
          selectedCharacteristics ?? this.selectedCharacteristics,
    );
  }
}

final addPetStepperProvider =
    NotifierProvider<AddPetStepperNotifier, AddPetStepperState>(
      AddPetStepperNotifier.new,
    );

class AddPetStepperNotifier extends Notifier<AddPetStepperState> {
  @override
  AddPetStepperState build() => const AddPetStepperState();

  void nextStep() {
    if (state.activeStep < 2) {
      state = state.copyWith(activeStep: state.activeStep + 1);
    }
  }

  void previousStep() {
    if (state.activeStep > 0) {
      state = state.copyWith(activeStep: state.activeStep - 1);
    }
  }

  void goToStep(int index) {
    if (index >= 0 && index <= 2) {
      state = state.copyWith(activeStep: index);
    }
  }

  void reset() {
    state = const AddPetStepperState();
  }

  void setCategory(String? category) {
    state = state.copyWith(selectedPetCategory: category);
  }

  void setGender(String? gender) {
    state = state.copyWith(selectedPetGender: gender);
  }

  void setAge(String? age) {
    state = state.copyWith(selectedPetAge: age);
  }

  void setLocation(String? location) {
    state = state.copyWith(selectedLocation: location);
  }

  void setImage(File? image) {
    state = state.copyWith(selectedImage: image);
  }

  void toggleCharacteristic(String characteristic) {
    final newSet = Set<String>.from(state.selectedCharacteristics);
    if (newSet.contains(characteristic)) {
      newSet.remove(characteristic);
    } else {
      newSet.add(characteristic);
    }
    state = state.copyWith(selectedCharacteristics: newSet);
  }

  String? validateStep(int stepIndex) {
    return switch (stepIndex) {
      0 => state.selectedImage == null ? 'Please select an image' : null,
      1 => null,
      2 =>
        state.selectedCharacteristics.isEmpty
            ? 'validatorCharacteristicsRequired'.tr()
            : null,
      _ => null,
    };
  }
}
