import 'package:flutter_test/flutter_test.dart';
import 'package:monetix_flutter/monetix_flutter.dart';

void main() {
  group('AdVersionRules', () {
    test('no rules never blocks', () {
      expect(AdVersionRules.none.blocks(71), isFalse);
    });

    test('listed build is blocked', () {
      const rules = AdVersionRules(disabledBuilds: {65, 66});
      expect(rules.blocks(65), isTrue);
      expect(rules.blocks(66), isTrue);
      expect(rules.blocks(67), isFalse);
    });

    test('minBuild blocks older builds only', () {
      const rules = AdVersionRules(minBuild: 71);
      expect(rules.blocks(65), isTrue);
      expect(rules.blocks(70), isTrue);
      expect(rules.blocks(71), isFalse);
      expect(rules.blocks(90), isFalse);
    });

    test('maxBuild blocks newer builds only', () {
      const rules = AdVersionRules(maxBuild: 71);
      expect(rules.blocks(71), isFalse);
      expect(rules.blocks(72), isTrue);
    });

    test('unknown build number is never blocked', () {
      const rules =
          AdVersionRules(disabledBuilds: {0}, minBuild: 71, maxBuild: 72);
      expect(rules.blocks(0), isFalse);
    });
  });
}
