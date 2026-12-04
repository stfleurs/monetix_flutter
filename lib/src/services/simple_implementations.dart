import 'dart:async';
import 'package:flutter/material.dart';
import '../interfaces/i_ad_analytics.dart';
import '../interfaces/i_ad_config_provider.dart';
import '../interfaces/i_ad_status_provider.dart';

/// A simple configuration provider that takes IDs as parameters.
class SimpleAdConfig extends ChangeNotifier implements IAdConfigProvider {
  @override
  final String? bannerAdUnitId;
  @override
  final String? interstitialAdUnitId;
  @override
  final String? rewardedAdUnitId;
  @override
  final String? nativeAdUnitId;
  bool _adsEnabled;
  @override
  bool get adsEnabled => _adsEnabled;
  set adsEnabled(bool value) {
    _adsEnabled = value;
    notifyListeners();
  }

  @override
  final List<String> testDeviceIds;

  Duration _rewardAdFreeDuration;
  @override
  Duration get rewardAdFreeDuration => _rewardAdFreeDuration;
  set rewardAdFreeDuration(Duration value) {
    _rewardAdFreeDuration = value;
    notifyListeners();
  }

  bool _enableRewardedBreak;
  @override
  bool get enableRewardedBreak => _enableRewardedBreak;
  set enableRewardedBreak(bool value) {
    _enableRewardedBreak = value;
    notifyListeners();
  }

  bool _usePauseAdsPill = false;
  @override
  bool get usePauseAdsPill => _usePauseAdsPill;
  set usePauseAdsPill(bool value) {
    _usePauseAdsPill = value;
    notifyListeners();
  }

  @override
  final int maxAdsPerRateLimitWindow;
  @override
  final Duration rateLimitWindowDuration;
  @override
  final Duration cooldownBetweenAdsDuration;

  bool _simulateNativeFailure;
  @override
  bool get simulateNativeFailure => _simulateNativeFailure;
  set simulateNativeFailure(bool value) {
    _simulateNativeFailure = value;
    notifyListeners();
  }

  @override
  void setAdsEnabledForDebug(bool value) => adsEnabled = value;
  @override
  void setSimulateNativeFailureForDebug(bool value) =>
      simulateNativeFailure = value;
  @override
  void setEnableRewardedBreakForDebug(bool value) =>
      enableRewardedBreak = value;
  @override
  void setUsePauseAdsPillForDebug(bool value) => usePauseAdsPill = value;

  Duration _nativeAdAutoRefreshInterval;
  @override
  Duration get nativeAdAutoRefreshInterval => _nativeAdAutoRefreshInterval;
  set nativeAdAutoRefreshInterval(Duration value) {
    _nativeAdAutoRefreshInterval = value;
    notifyListeners();
  }

  Set<int> _adsDisabledBuilds;
  @override
  Set<int> get adsDisabledBuilds => _adsDisabledBuilds;
  set adsDisabledBuilds(Set<int> value) {
    _adsDisabledBuilds = Set.unmodifiable(value);
    notifyListeners();
  }

  int _adsMinBuild;
  @override
  int get adsMinBuild => _adsMinBuild;
  set adsMinBuild(int value) {
    _adsMinBuild = value;
    notifyListeners();
  }

  int _adsMaxBuild;
  @override
  int get adsMaxBuild => _adsMaxBuild;
  set adsMaxBuild(int value) {
    _adsMaxBuild = value;
    notifyListeners();
  }

  int _appBuildNumber;
  @override
  int get appBuildNumber => _appBuildNumber;
  set appBuildNumber(int value) {
    _appBuildNumber = value;
    notifyListeners();
  }

  bool _adsEmergencyKill;
  @override
  bool get adsEmergencyKill => _adsEmergencyKill;
  set adsEmergencyKill(bool value) {
    _adsEmergencyKill = value;
    notifyListeners();
  }

  Set<int> _adsSparedBuilds;
  @override
  Set<int> get adsSparedBuilds => _adsSparedBuilds;
  set adsSparedBuilds(Set<int> value) {
    _adsSparedBuilds = Set.unmodifiable(value);
    notifyListeners();
  }

  SimpleAdConfig({
    this.bannerAdUnitId,
    this.interstitialAdUnitId,
    this.rewardedAdUnitId,
    this.nativeAdUnitId,
    bool adsEnabled = true,
    this.testDeviceIds = const [],
    Duration rewardAdFreeDuration = const Duration(minutes: 15),
    bool enableRewardedBreak = true,
    bool usePauseAdsPill = false,
    Duration nativeAdAutoRefreshInterval = const Duration(seconds: 60),
    this.maxAdsPerRateLimitWindow = 2,
    this.rateLimitWindowDuration = const Duration(hours: 1),
    this.cooldownBetweenAdsDuration = const Duration(seconds: 35),
    bool simulateNativeFailure = false,
    Set<int> adsDisabledBuilds = const {},
    int adsMinBuild = 0,
    int adsMaxBuild = 0,
    int appBuildNumber = 0,
    bool adsEmergencyKill = false,
    Set<int> adsSparedBuilds = const {},
  })  : _adsEnabled = adsEnabled,
        _adsEmergencyKill = adsEmergencyKill,
        _adsSparedBuilds = Set.unmodifiable(adsSparedBuilds),
        _adsDisabledBuilds = Set.unmodifiable(adsDisabledBuilds),
        _adsMinBuild = adsMinBuild,
        _adsMaxBuild = adsMaxBuild,
        _appBuildNumber = appBuildNumber,
        _rewardAdFreeDuration = rewardAdFreeDuration,
        _enableRewardedBreak = enableRewardedBreak,
        _usePauseAdsPill = usePauseAdsPill,
        _nativeAdAutoRefreshInterval = nativeAdAutoRefreshInterval,
        _simulateNativeFailure = simulateNativeFailure;
}

/// An analytics provider that prints events to the console.
class ConsoleAdAnalytics extends IAdAnalytics {
  final bool verbose;
  ConsoleAdAnalytics({this.verbose = false});

  @override
  Future<void> logAdRequest(
      {required String adType,
      required String adUnitId,
      required String screen,
      required String placement}) async {
    if (verbose)
      debugPrint('[AdAnalytics] Request: $adType ($placement) on $screen');
  }

  @override
  Future<void> logAdImpression(
      {required String adType,
      required String adUnitId,
      required String screen,
      required String placement,
      int? loadDurationMs,
      bool isFallback = false}) async {
    debugPrint(
        '[AdAnalytics] Impression: $adType ($placement) on $screen ${isFallback ? '(FALLBACK)' : ''}');
  }

  @override
  Future<void> logAdFailure(
      {required String adType,
      required String adUnitId,
      required String errorCode,
      required String screen,
      required String placement}) async {
    debugPrint(
        '[AdAnalytics] FAILURE: $adType ($placement) on $screen - Error: $errorCode');
  }

  @override
  Future<void> logAdRevenue(
      {required double value,
      required String currency,
      required String adType,
      required String adUnitId,
      required String screen,
      required String placement}) async {
    debugPrint('[AdAnalytics] REVENUE: $value $currency from $adType');
  }

  @override
  Future<void> logAdRewardEarned(
      {required String adType,
      required String screen,
      required String placement}) async {
    debugPrint('[AdAnalytics] REWARD EARNED: $adType on $screen');
  }

  @override
  void startPostAdWindow(String adType) {
    if (verbose) debugPrint('[AdAnalytics] Post-ad window started for $adType');
  }
}

/// A basic status provider with in-memory state.
class BasicAdStatus extends ChangeNotifier implements IAdStatusProvider {
  bool _isPremium = false;
  final _controller = StreamController<bool>.broadcast();

  @override
  bool get isPremium => _isPremium;

  set isPremium(bool value) {
    _isPremium = value;
    _controller.add(value);
    notifyListeners();
  }

  @override
  Stream<bool> get premiumStatusStream => _controller.stream;

  @override
  void setPremiumForDebug(bool value) => isPremium = value;

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  void showPurchaseScreen(dynamic context) {
    debugPrint('Show purchase screen requested');
  }

  @override
  String pauseAdsLabel = "Pause Ads (15 min)";
  @override
  String rewardSheetTitle = "Ad-Free Break";
  @override
  String rewardSheetDescription =
      "Watch a short ad to remove all ads for 15 minutes.";
  @override
  String watchAdButtonLabel = "Watch Now";
  @override
  String alreadyAdFreeLabel = "Ads are Paused";
  @override
  String minutesRemainingLabel = "min remaining";
  @override
  String upgradeLabel = "Upgrade";
  @override
  String tiredOfAdsLabel = "Tired of ads?";
  @override
  String goPremiumLabel = "Go premium for zero ads.";
  @override
  String okLabel = "OK";
  @override
  String closeLabel = "Close";
  @override
  String loadingLabel = "Loading...";
  @override
  String loadAdLabel = "Load Ad";
  @override
  String adPlayingLabel = "Ad is playing";
  @override
  String rateLimitedLabel = "Come back later";
  @override
  String cooldownLabel = "Please wait";
}
