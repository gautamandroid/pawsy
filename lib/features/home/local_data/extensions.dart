import 'dart:ui';

enum RegistrationType { newPet, lostPet, foundPet, volunteer }

extension RegistrationTypeX on RegistrationType {
  String get title => switch (this) {
    RegistrationType.newPet => 'registerNewPet',
    RegistrationType.lostPet => 'registerLostPet',
    RegistrationType.foundPet => 'registerFoundPet',
    RegistrationType.volunteer => 'registerVolunteer',
  };
}

class RegistrationItem {
  const RegistrationItem({required this.type, required this.onTap});

  final RegistrationType type;
  final VoidCallback onTap;

  String get title => type.title;
}
