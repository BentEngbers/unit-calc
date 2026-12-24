import 'package:test/expect.dart';
import 'package:test/scaffolding.dart';
import 'package:unit_calc/src/calc/enum/mass_unit.dart';
import 'package:unit_calc/src/calc/numbers/mass_per_volume_time.dart';

import 'mass_per_volume_test.dart';

void main() {
  group('AmountPerMLTime', () {
    test("throws an error if initialized with negative number", () {
      expect(
        () => MassPerVolumeTime(-4, MassUnit.microGram, .milliLiters, .hour),
        throwsAssertionError,
      );
    });
    test("check the to string method", () {
      expect(
        '${const MassPerVolumeTime(1.2, U(factorToNg: 1), .milliLiters, .minute)}',
        "1.2 U/ml/min",
      );
    });
    test("json round trips", () {
      const massPerVolumeTime = MassPerVolumeTime(
        1.2,
        U(factorToNg: 1),
        .milliLiters,
        .minute,
      );
      expect(
        MassPerVolumeTime.fromJson(massPerVolumeTime.toJson()),
        massPerVolumeTime,
      );
    });
    test("hashCode", () {
      const massPerVolumeTime = MassPerVolumeTime(
        1.2,
        U(factorToNg: 1),
        .milliLiters,
        .minute,
      );
      const massPerVolumeTime2 = MassPerVolumeTime(
        1.2,
        U(factorToNg: 1),
        .milliLiters,
        .hour,
      );
      expect(massPerVolumeTime.hashCode, isNot(massPerVolumeTime2.hashCode));
    });
    const List<MassPerVolumeTime> decreasingMassPerVolumeTime = [
      MassPerVolumeTime(5, MassUnit.gram, .milliLiters, .hour),
      MassPerVolumeTime(5, MassUnit.gram, .milliLiters, .minute),
      MassPerVolumeTime(5, MassUnit.milliGram, .milliLiters, .minute),
    ];
    for (final current in decreasingMassPerVolumeTime) {
      final previousValues = decreasingMassPerVolumeTime.takeWhile(
        (value) => value != current,
      );
      for (final previous in previousValues) {
        test("$previous > $current", () {
          expect(previous > current, isTrue);
        });
        test("$previous >= $current", () {
          expect(previous >= current, isTrue);
        });
      }
    }
    test("wrong json", () {
      expect(
        () => MassPerVolumeTime.fromJson("5 mg/ml"),
        throwsInvalidJsonException,
      );
    });
  });
}
