import '../../exceptions.dart';

sealed class const MassUnit({
  required final String displayName,
  required final num factorNanoGr,
}) {
  static const kiloGram = KiloGram._();
  static const gram = Gram._();
  static const milliGram = MilliGram._();
  static const microGram = MicroGram._();
  static const nanoGram = NanoGram._();

  factory fromJson(String json) => switch (json) {
    MilliGram._name => milliGram,
    MicroGram._name => microGram,
    NanoGram._name => nanoGram,
    Gram._name => gram,
    KiloGram._name => kiloGram,
    _ when json.startsWith(U._name) => U(
      factorToNg: num.parse(
        json.replaceFirst("U(factorNanoGr: ", '').replaceFirst(")", ""),
      ),
    ),
    _ => throw const InvalidMassUnitException(),
  };

  num convertFactor({required MassUnit to}) => factorNanoGr / to.factorNanoGr;

  String toJson() => displayName;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MassUnit &&
          runtimeType == other.runtimeType &&
          factorNanoGr == other.factorNanoGr;

  @override
  int get hashCode => Object.hash(displayName, factorNanoGr);

  @override
  String toString() => displayName;
}

class const NanoGram._() extends MassUnit {
  static const _name = "nanogr";
  this : super(displayName: _name, factorNanoGr: 1);
}

class const MicroGram._() extends MassUnit {
  static const _name = "mcg";
  this : super(displayName: _name, factorNanoGr: 1000);
}

class const MilliGram._() extends MassUnit {
  static const _name = "mg";
  this : super(displayName: _name, factorNanoGr: 1000000);
}

class const Gram._() extends MassUnit {
  static const _name = "g";
  this : super(displayName: _name, factorNanoGr: 1000000000);
}

class const KiloGram._() extends MassUnit {
  static const _name = "kg";
  this : super(displayName: _name, factorNanoGr: 1000000000000);
}

class const U({required num factorToNg}) extends MassUnit {
  static const _name = "U";
  this : super(displayName: _name, factorNanoGr: factorToNg);

  @override
  String toJson() => "U(factorNanoGr: $factorNanoGr)";
}
