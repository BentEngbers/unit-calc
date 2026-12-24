class const InvalidMassUnitException() implements Exception {
  @override
  String toString() =>
      'InvalidMassUnitException: The given string was an invalid MassUnit';
}

class InvalidJsonException(final String json) implements Exception {
  @override
  String toString() => "InvalidJsonException: \"$json\"";
}
