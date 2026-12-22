// GENERATED — DO NOT EDIT. schemaHash=sha256:3df9b30303c3990a7be296295d553430fee96880abd2a1e3c2be976745436827 contractHash=sha256:d6ac02997acfeac5fb7934426579ade9845f1581abc2511f1b5547e1e24a6ec7 generator=tkwf_dart_codegen v0.1.0

enum PaymentLogStatus {
  pending('PENDING'),
  paid('PAID');

  const PaymentLogStatus(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static PaymentLogStatus fromWire(String value) {
    switch (value) {
      case 'PENDING':
        return PaymentLogStatus.pending;
      case 'PAID':
        return PaymentLogStatus.paid;
      default:
        throw FormatException('Unknown PaymentLogStatus wire value: $value');
    }
  }

  String toJson() => wireValue;
}

enum SortEnumType {
  asc('ASC'),
  desc('DESC');

  const SortEnumType(this.wireValue);

  /// Original schema enum token (stable wire value).
  final String wireValue;

  static SortEnumType fromWire(String value) {
    switch (value) {
      case 'ASC':
        return SortEnumType.asc;
      case 'DESC':
        return SortEnumType.desc;
      default:
        throw FormatException('Unknown SortEnumType wire value: $value');
    }
  }

  String toJson() => wireValue;
}
