import 'package:easy_localization/easy_localization.dart';

class PetCharacteristics {
  static const List<String> characteristics = [
    'traitPlayful',
    'traitCalm',
    'traitFriendly',
    'traitEnergetic',
    'traitLoyal',
    'traitAffectionate',
    'traitIndependent',
    'traitProtective',
    'traitCurious',
    'traitGentle',
    'traitIntelligent',
    'traitObedient',
    'traitAlert',
    'traitSocial',
    'traitPatient',
    'traitVocal',
    'traitAdventurous',
    'traitShy',
    'traitClingy',
    'traitMischievous',
    'traitSensitive',
    'traitCuddly',
    'traitBrave',
    'traitQuiet',
    'traitAgile',
  ];

  static String getTranslatedValue(String characteristic) {
    return characteristic.tr();
  }
}
