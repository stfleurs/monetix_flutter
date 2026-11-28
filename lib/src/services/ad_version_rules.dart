/// Version-scoped ad rules: lets a host app silence ad requests for specific
/// builds without shipping an update.
///
/// Rules are expressed as a build number (the `+N` in `1.4.9+71`), never a
/// version name, because that is what the platform reports reliably.
///
/// - [disabledBuilds]: exact builds that must never request an ad.
/// - [minBuild] / [maxBuild]: inclusive bounds; `0` means "no bound".
///
/// A build of `0` (unknown, e.g. the platform call failed) is never excluded:
/// a broken plugin must not silently kill an app's revenue.
class AdVersionRules {
  /// Builds that must never request an ad.
  final Set<int> disabledBuilds;

  /// Lower bound (inclusive). `0` = unbounded.
  final int minBuild;

  /// Upper bound (inclusive). `0` = unbounded.
  final int maxBuild;

  const AdVersionRules({
    this.disabledBuilds = const {},
    this.minBuild = 0,
    this.maxBuild = 0,
  });

  static const AdVersionRules none = AdVersionRules();

  /// True when [buildNumber] must not request ads.
  bool blocks(int buildNumber) {
    if (buildNumber <= 0) return false;
    if (disabledBuilds.contains(buildNumber)) return true;
    if (minBuild > 0 && buildNumber < minBuild) return true;
    if (maxBuild > 0 && buildNumber > maxBuild) return true;
    return false;
  }

  @override
  String toString() =>
      'AdVersionRules(disabledBuilds: $disabledBuilds, min: $minBuild, max: $maxBuild)';
}
