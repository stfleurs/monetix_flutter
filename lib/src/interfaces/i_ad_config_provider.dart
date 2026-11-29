import 'package:flutter/foundation.dart';

abstract class IAdConfigProvider extends Listenable {
  String? get bannerAdUnitId;
  String? get interstitialAdUnitId;
  String? get rewardedAdUnitId;
  String? get nativeAdUnitId;

  /// Global toggle to enable/disable ads.
  bool get adsEnabled;

  /// Builds that must never request an ad (the `+N` in `1.4.9+71`).
  /// Empty = no rule. Version rules never block rewarded ads: those are
  /// user-initiated, so they stay available as the ad-free escape hatch.
  Set<int> get adsDisabledBuilds => const {};

  /// Inclusive lower bound of the ad-serving build range. 0 = unbounded.
  int get adsMinBuild => 0;

  /// Inclusive upper bound of the ad-serving build range. 0 = unbounded.
  int get adsMaxBuild => 0;

  /// The running build number, used against [adsDisabledBuilds],
  /// [adsMinBuild] and [adsMaxBuild]. 0 = unknown, which never matches.
  int get appBuildNumber => 0;

  /// Emergency stop, separate from [adsEnabled].
  ///
  /// `true` stops every ad in every build **except** those listed in
  /// [adsSparedBuilds]. Use it when something is going wrong with ads and the
  /// newest release must keep earning while everything older goes quiet.
  bool get adsEmergencyKill => false;

  /// Builds that keep serving ads while [adsEmergencyKill] is on.
  ///
  /// Keep this as short as possible - normally just the build that is live
  /// right now. Empty means the emergency kill stops everything.
  Set<int> get adsSparedBuilds => const {};

  /// Debug/testing hook to toggle [adsEnabled] at runtime.
  void setAdsEnabledForDebug(bool value) {}

  /// Debug/Simulation: Force the UI to show the fallback banner instead of the native ad.
  bool get simulateNativeFailure => false;

  /// Debug/testing hook to toggle [simulateNativeFailure] at runtime.
  void setSimulateNativeFailureForDebug(bool value) {}

  /// Test device IDs for Google Mobile Ads.
  List<String> get testDeviceIds => ['EMULATOR'];

  /// Reward Policy Configuration
  bool get enableRewardedBreak => true;

  /// Show the explicit "Pause Ads" pill in the header instead of the minimal X.
  /// Default is false (X icon).
  bool get usePauseAdsPill => false;

  /// Debug/testing hook to toggle [enableRewardedBreak] at runtime.
  void setEnableRewardedBreakForDebug(bool value) {}

  /// Debug/testing hook to toggle [usePauseAdsPill] at runtime.
  void setUsePauseAdsPillForDebug(bool value) {}

  Duration get rewardAdFreeDuration => const Duration(minutes: 15);
  int get maxAdsPerRateLimitWindow => 2;
  Duration get rateLimitWindowDuration => const Duration(hours: 1);
  Duration get cooldownBetweenAdsDuration => const Duration(seconds: 35);

  /// Auto-refresh interval for active native ads.
  /// Set to [Duration.zero] or null-equivalent to disable periodic refresh.
  /// Must be at least 30 seconds to adhere to AdMob policy if enabled.
  Duration get nativeAdAutoRefreshInterval => const Duration(seconds: 60);
}
