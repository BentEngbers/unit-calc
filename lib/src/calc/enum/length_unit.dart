enum LengthUnit(final int factorToCentiMeter, final String displayName) {
  meter(100, "m"),
  centiMeter(1, "cm");

  double convertFactor({required LengthUnit toLength}) =>
      factorToCentiMeter / toLength.factorToCentiMeter;

  String toJson() => displayName;
  factory LengthUnit.fromJson(String json) =>
      LengthUnit.values.firstWhere((e) => e.displayName == json);
}
