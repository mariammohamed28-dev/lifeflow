import 'package:flutter_test/flutter_test.dart';

import 'package:lifeflow/core/models/account_access.dart';

import 'package:lifeflow/features/create_request/data/create_request_model.dart';

void main() {
  group('Account Access Tests', () {
    test('Default user cannot create requests or find donors', () {
      const access = AccountAccess();

      expect(access.canCreateRequest, isFalse);

      expect(access.canFindDonors, isFalse);

      expect(access.canManageRequests, isFalse);

      expect(access.isUser, isTrue);
    });

    for (final role in ['hospital', 'bloodBank']) {
      test('$role requires verification to create requests', () {
        for (final verified in [true, false]) {
          final access = AccountAccess.fromJson({
            'role': role,
            'isVerified': verified,
          });

          expect(access.canCreateRequest, verified);

          expect(access.canManageRequests, verified);

          expect(access.canFindDonors, verified);
        }
      });
    }
  });

  group('Blood Request Model Tests', () {
    final sample = <String, dynamic>{
      'hospitalName': 'Demo Hospital',

      'bloodType': 'O+',

      'location': 'Demo City',

      'date': '2026-12-14 14:00',

      'notes': '',

      'numberOfUnits': 2,

      'status': 'Active',
    };

    // Test Default Urgency

    test('Older requests default to normal urgency', () {
      final request = BloodRequestModel.fromJson(sample, 'demo');

      expect(request.urgency, 'normal');

      expect(request.id, 'demo');

      expect(request.numberOfUnits, 2);
    });

    // Test Critical Urgency

    test('Critical urgency survives serialization', () {
      final request = BloodRequestModel.fromJson({
        ...sample,
        'urgency': 'critical',
      }, 'demo');

      expect(request.urgency, 'critical');

      expect(request.toMap()['urgency'], 'critical');
    });

    // Test Invalid Number Of Units

    test('Invalid unit count throws a format exception', () {
      expect(
        () => BloodRequestModel.fromJson({
          ...sample,
          'numberOfUnits': 'invalid',
        }, 'demo'),

        throwsFormatException,
      );
    });
  });
}
