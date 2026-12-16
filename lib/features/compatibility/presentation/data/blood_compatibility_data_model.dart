class BloodCompatibilityDataModel {
  final String bloodType;
  final List<String> canDonateTo;
  final List<String> canReceiveFrom;

  const BloodCompatibilityDataModel({
    required this.bloodType,
    required this.canDonateTo,
    required this.canReceiveFrom,
  });
}

const List<BloodCompatibilityDataModel> bloodCompatibilityData = [
  BloodCompatibilityDataModel(
    bloodType: 'A+',
    canDonateTo: ['A+', 'AB+'],
    canReceiveFrom: ['A+', 'A-', 'O+', 'O-'],
  ),
  BloodCompatibilityDataModel(
    bloodType: 'A-',
    canDonateTo: ['A+', 'A-', 'AB+', 'AB-'],
    canReceiveFrom: ['A-', 'O-'],
  ),
  BloodCompatibilityDataModel(
    bloodType: 'B+',
    canDonateTo: ['B+', 'AB+'],
    canReceiveFrom: ['B+', 'B-', 'O+', 'O-'],
  ),
  BloodCompatibilityDataModel(
    bloodType: 'B-',
    canDonateTo: ['B+', 'B-', 'AB+', 'AB-'],
    canReceiveFrom: ['B-', 'O-'],
  ),
  BloodCompatibilityDataModel(
    bloodType: 'AB+',
    canDonateTo: ['AB+'],
    canReceiveFrom: ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'],
  ),
  BloodCompatibilityDataModel(
    bloodType: 'AB-',
    canDonateTo: ['AB+', 'AB-'],
    canReceiveFrom: ['A-', 'B-', 'AB-', 'O-'],
  ),
  BloodCompatibilityDataModel(
    bloodType: 'O+',
    canDonateTo: ['A+', 'B+', 'AB+', 'O+'],
    canReceiveFrom: ['O+', 'O-'],
  ),
  BloodCompatibilityDataModel(
    bloodType: 'O-',
    canDonateTo: ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'],
    canReceiveFrom: ['O-'],
  ),
];
