/// All remotely-controllable feature flags for the app.
///
/// Add a new entry here whenever a feature needs to be toggled from the backend
/// without a release. Set a sensible default in [defaultFeatureFlags].
///
/// {@category Business Logic}
enum FeatureFlags {
  exampleFlag('example_flag', isExperimentFlag: false);

  const FeatureFlags(this.dbKey, {required this.isExperimentFlag});

  final String dbKey;

  /// Whether this flag is an A/B experiment rather than a simple on/off toggle.
  final bool isExperimentFlag;

  static FeatureFlags? parse(String input) {
    for (final FeatureFlags flag in values) {
      if (flag.dbKey == input) return flag;
    }
    return null;
  }
}

// ignore: non_constant_identifier_names
final Map<String, dynamic> defaultFeatureFlags = <String, dynamic>{FeatureFlags.exampleFlag.dbKey: false};

/// A/B test variant identifiers.
enum ABTestVariants {
  control('control'),
  variantA('variant_a'),
  variantB('variant_b');

  const ABTestVariants(this.value);

  final String value;

  static ABTestVariants parse(String? value) {
    return ABTestVariants.values.firstWhere(
      (ABTestVariants v) => v.value == value,
      orElse: () => ABTestVariants.control,
    );
  }
}
