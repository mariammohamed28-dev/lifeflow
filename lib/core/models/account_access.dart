import '../enums/app_role.dart';

class AccountAccess {
  final AppRole role;
  final bool isVerified;
  final String? organizationName;

  const AccountAccess({
    this.role = AppRole.user,
    this.isVerified = false,
    this.organizationName,
  });

  bool get isUser => role == AppRole.user;

  bool get isHospital => role == AppRole.hospital;

  bool get isBloodBank => role == AppRole.bloodBank;

  bool get isAdmin => role == AppRole.admin && isVerified;

  bool get isInstitution => isHospital || isBloodBank;

  bool get isVerifiedInstitution => isInstitution && isVerified;

  bool get canFindDonors => isVerifiedInstitution;

  bool get canCreateRequest => isVerifiedInstitution;

  bool get canManageRequests => isVerifiedInstitution;

  factory AccountAccess.fromJson(Map<String, dynamic> json) {
    AppRole role;

    switch (json['role']) {
      case 'hospital':
        role = AppRole.hospital;
        break;

      case 'bloodBank':
        role = AppRole.bloodBank;
        break;

      case 'admin':
        role = AppRole.admin;
        break;

      default:
        role = AppRole.user;
    }

    return AccountAccess(
      role: role,
      isVerified: json['isVerified'] == true,
      organizationName:
          json['organizationName'] is String
              ? json['organizationName'] as String
              : null,
    );
  }
}
