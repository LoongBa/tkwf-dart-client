import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sdk_lab/contract/tkwf_contract.g.dart';
import 'package:sdk_lab/lab/lab_fixture_meta.dart';

import 'support/lab_paths.dart';

void main() {
  group('[C10] shared fixture and generated scalars', () {
    test('[C10] repository fixture version and fingerprint match', () {
      final fixture = File(
        '${repoRoot().path}${Platform.pathSeparator}fixtures'
        '${Platform.pathSeparator}cross-sdk-vectors.json',
      );
      expect(fixture.existsSync(), isTrue, reason: 'expected ${fixture.path}');
      final vectors = readJson(fixture);
      expect(vectors['fixtureVersion'], supportedFixtureVersion);
      expect(sha256HexOfFile(fixture), crossSdkFixtureSha256);
    });

    test('[C10] generated enum and Decimal semantics', () {
      expect(PaymentLogStatus.paid.wireValue, 'PAID');
      expect(PaymentLogStatus.pending.wireValue, 'PENDING');
      final log = PaymentLog.fromJson(<String, dynamic>{
        'id': 1,
        'amount': '0.10',
        'paymentTime': '2026-01-01T00:00:00Z',
        'status': 'PAID',
      });
      expect(log.amount, isA<String>());
      expect(log.amount, '0.10');
    });
  });
}
