import '../model/viaje_escolar.dart';

class ViajeEscolarService {
  
  ViajeEscolar calcularCostoViaje(int numeroAlumnos) {
    double costoPorAlumno;
    double costoTotal;
    String explicacion;

    if (numeroAlumnos >= 100) {
      costoPorAlumno = 65.0;
      costoTotal = numeroAlumnos * costoPorAlumno;
      explicacion = '100 alumnos o mas: \$65.00 por alumno';
    } else if (numeroAlumnos >= 50 && numeroAlumnos <= 99) {
      costoPorAlumno = 70.0;
      costoTotal = numeroAlumnos * costoPorAlumno;
      explicacion = '50 a 99 alumnos: \$70.00 por alumno';
    } else if (numeroAlumnos >= 30 && numeroAlumnos <= 49) {
      costoPorAlumno = 95.0;
      costoTotal = numeroAlumnos * costoPorAlumno;
      explicacion = '30 a 49 alumnos: \$95.00 por alumno';
    } else {
      costoPorAlumno = 4000.0 / numeroAlumnos;
      costoTotal = 4000.0;
      explicacion = 'Menos de 30 alumnos: Costo fijo de \$4000.00';
    }

    return ViajeEscolar(
      numeroAlumnos: numeroAlumnos,
      costoPorAlumno: costoPorAlumno,
      costoTotal: costoTotal,
      explicacion: explicacion,
    );
  }

  bool validarNumeroAlumnos(String input) {
    if (input.trim().isEmpty) {
      return false;
    }
    
    try {
      int numero = int.parse(input);
      return numero > 0;
    } catch (e) {
      return false;
    }
  }

  String obtenerMensajeError(String input) {
    if (input.trim().isEmpty) {
      return 'Por favor ingresa el numero de alumnos';
    }
    
    try {
      int numero = int.parse(input);
      if (numero <= 0) {
        return 'El numero de alumnos debe ser mayor a 0';
      }
    } catch (e) {
      return 'Por favor ingresa un numero valido';
    }
    
    return '';
  }
}