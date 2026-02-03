class ViajeEscolar {
  final int numeroAlumnos;
  final double costoPorAlumno;
  final double costoTotal;
  final String explicacion;

  ViajeEscolar({
    required this.numeroAlumnos,
    required this.costoPorAlumno,
    required this.costoTotal,
    required this.explicacion,
  });

  @override
  String toString() {
    return 'ViajeEscolar{numeroAlumnos: $numeroAlumnos, costoPorAlumno: $costoPorAlumno, costoTotal: $costoTotal}';
  }
}