enum VolumeUnit(final int factorMl, final String displayName) {
  milliLiters(1, "ml"),
  liter(1000, "l");

  static VolumeUnit volumeFromString(String str) =>
      VolumeUnit.values.firstWhere((e) => e.displayName == str);
  factory VolumeUnit.fromJson(String str) => volumeFromString(str);

  String toJson() => displayName;
  num convertFactor({required VolumeUnit to}) => factorMl / to.factorMl;
}
