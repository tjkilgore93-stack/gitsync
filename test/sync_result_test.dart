import 'package:flutter_test/flutter_test.dart';
import 'package:GitSync/api/sync_result.dart';

void main() {
  group('isSyncResultSuccessful', () {
    test('rejects an inner error even when pull and push report no changes', () {
      expect(
        isSyncResultSuccessful(innerError: true, pullResult: false, pushResult: false),
        isFalse,
      );
    });

    test('rejects a failed pull result', () {
      expect(
        isSyncResultSuccessful(innerError: false, pullResult: null, pushResult: false),
        isFalse,
      );
    });

    test('rejects a failed push result', () {
      expect(
        isSyncResultSuccessful(innerError: false, pullResult: false, pushResult: null),
        isFalse,
      );
    });

    test('accepts a successful sync with no changes', () {
      expect(
        isSyncResultSuccessful(innerError: false, pullResult: false, pushResult: false),
        isTrue,
      );
    });

    test('accepts a successful sync that pulled or pushed changes', () {
      expect(
        isSyncResultSuccessful(innerError: false, pullResult: true, pushResult: false),
        isTrue,
      );
      expect(
        isSyncResultSuccessful(innerError: false, pullResult: false, pushResult: true),
        isTrue,
      );
    });
  });
}
