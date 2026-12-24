enum TimeUnit(final int factorSeconds, final String displayName) {
  second(1, "sec"),
  minute(60, "min"),
  hour(60 * 60, "hr");

  double convertFactor({required TimeUnit toTime}) =>
      factorSeconds / toTime.factorSeconds;

  String toJson() => displayName;

  factory TimeUnit.fromJson(String json) =>
      TimeUnit.values.firstWhere((e) => e.displayName == json);
}
