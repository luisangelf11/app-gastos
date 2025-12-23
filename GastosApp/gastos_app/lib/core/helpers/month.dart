enum Month {
  january(1, 'Enero'),
  february(2, 'Febrero'),
  march(3, 'Marzo'),
  april(4, 'Abril'),
  may(5, 'Mayo'),
  june(6, 'Junio'),
  july(7, 'Julio'),
  august(8, 'Agosto'),
  september(9, 'Septiembre'),
  october(10, 'Octubre'),
  november(11, 'Noviembre'),
  december(12, 'Diciembre');

  final int monthNumber;
  final String displayName;

  const Month(this.monthNumber, this.displayName);

  static Month fromNumber(int number) {
    return Month.values.firstWhere(
      (m) => m.monthNumber == number,
      orElse: () => throw ArgumentError('Número de mes inválido: $number'),
    );
  }
}