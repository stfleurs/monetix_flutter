import 'package:flutter_test/flutter_test.dart';
import 'package:monetix_flutter/monetix_flutter.dart';

/// Minimal status provider for gate tests: no premium, no UI strings.
class _TestStatus implements IAdStatusProvider {
  @override
  bool get isPremium => false;

  @override
  Stream<bool> get premiumStatusStream => const Stream<bool>.empty();

  @override
  void showPurchaseScreen(dynamic context) {}

  @override
  String get pauseAdsLabel => '';
  @override
  String get rewardSheetTitle => '';
  @override
  String get rewardSheetDescription => '';
  @override
  String get watchAdButtonLabel => '';
  @override
  String get alreadyAdFreeLabel => '';
  @override
  String get minutesRemainingLabel => '';
  @override
  String get upgradeLabel => '';
  @override
  String get tiredOfAdsLabel => '';
  @override
  String get goPremiumLabel => '';
  @override
  String get okLabel => '';
  @override
  String get closeLabel => '';
  @override
  String get loadingLabel => '';
  @override
  String get loadAdLabel => '';
  @override
  String get adPlayingLabel => '';
  @override
  String get rateLimitedLabel => '';
  @override
  String get cooldownLabel => '';

  @override
  void setPremiumForDebug(bool value) {}

  @override
  void addListener(dynamic Function() listener) {}
  @override
  void removeListener(dynamic Function() listener) {}
  @override
  void notifyListeners() {}
  @override
  void dispose() {}
}

void main() {
  group('MonetizationGate build rules', () {
    MonetizationGate buildGate(SimpleAdConfig config) {
      final status = _TestStatus();
      return MonetizationGate(
        configProvider: config,
        statusProvider: status,
        rewardedService: RewardedMonetizationService(
          config,
          statusProvider: status,
          autoLoad: false,
        ),
      );
    }

    test('blocked build disables banner, native and interstitial', () {
      final gate = buildGate(SimpleAdConfig(
        adsDisabledBuilds: const {65},
        appBuildNumber: 65,
      ));
      expect(gate.evaluateBanner().allowed, isFalse);
      expect(gate.evaluateNative().allowed, isFalse);
      expect(gate.evaluateInterstitial().allowed, isFalse);
      gate.dispose();
    });

    test('blocked build still allows rewarded ads', () {
      final gate = buildGate(SimpleAdConfig(
        adsDisabledBuilds: const {65},
        appBuildNumber: 65,
      ));
      expect(gate.evaluateRewarded().allowed, isTrue);
      gate.dispose();
    });

    test('allowed build serves banner and interstitial', () {
      final gate = buildGate(SimpleAdConfig(
        adsDisabledBuilds: const {65},
        appBuildNumber: 71,
      ));
      expect(gate.evaluateBanner().allowed, isTrue);
      expect(gate.evaluateInterstitial().allowed, isTrue);
      gate.dispose();
    });

    test('min and max bounds are inclusive', () {
      var gate = buildGate(SimpleAdConfig(adsMinBuild: 71, appBuildNumber: 70));
      expect(gate.evaluateBanner().allowed, isFalse);
      gate.dispose();
      gate = buildGate(SimpleAdConfig(adsMinBuild: 71, appBuildNumber: 71));
      expect(gate.evaluateBanner().allowed, isTrue);
      gate.dispose();
      gate = buildGate(SimpleAdConfig(adsMaxBuild: 71, appBuildNumber: 72));
      expect(gate.evaluateBanner().allowed, isFalse);
      gate.dispose();
    });

    test('emergency kill stops ads on every unspared build', () {
      final gate = buildGate(SimpleAdConfig(
        adsEmergencyKill: true,
        adsSparedBuilds: const {72},
        appBuildNumber: 70,
      ));
      expect(gate.evaluateBanner().allowed, isFalse);
      expect(gate.evaluateInterstitial().allowed, isFalse);
      gate.dispose();
    });

    test('emergency kill spares the listed live build', () {
      final gate = buildGate(SimpleAdConfig(
        adsEmergencyKill: true,
        adsSparedBuilds: const {72},
        appBuildNumber: 72,
      ));
      expect(gate.evaluateBanner().allowed, isTrue);
      expect(gate.evaluateNative().allowed, isTrue);
      gate.dispose();
    });

    test('empty spared set means the emergency kill stops everything', () {
      final gate = buildGate(SimpleAdConfig(
        adsEmergencyKill: true,
        appBuildNumber: 72,
      ));
      expect(gate.evaluateBanner().allowed, isFalse);
      gate.dispose();
    });

    test('emergency kill keeps rewarded ads available', () {
      final gate = buildGate(SimpleAdConfig(
        adsEmergencyKill: true,
        appBuildNumber: 70,
      ));
      expect(gate.evaluateRewarded().allowed, isTrue);
      gate.dispose();
    });

    test('emergency kill off leaves ads untouched', () {
      final gate = buildGate(SimpleAdConfig(appBuildNumber: 70));
      expect(gate.evaluateBanner().allowed, isTrue);
      gate.dispose();
    });

    test('global adsEnabled=false wins even on an allowed build', () {
      final gate =
          buildGate(SimpleAdConfig(adsEnabled: false, appBuildNumber: 71));
      expect(gate.evaluateBanner().allowed, isFalse);
      gate.dispose();
    });
  });
}
