class NumeroCapicua {
  final int numeroOriginal;
  final String numeroOriginalString;
  final String numeroInvertidoString;
  final bool esCapicua;

  NumeroCapicua({
    required this.numeroOriginal,
    required this.numeroOriginalString,
    required this.numeroInvertidoString,
    required this.esCapicua,
  });

  @override
  String toString() {
    return 'NumeroCapicua{numeroOriginal: $numeroOriginal, esCapicua: $esCapicua}';
  }
}