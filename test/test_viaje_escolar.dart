import 'package:flutter_test/flutter_test.dart';
import '../lib/service/viaje_escolar_service.dart';

/* Metodo principal */
void main(){
  //Instanciar para poder hacer pruebas, en este caso viaje escolar service
  final service = ViajeEscolarService();

  print('====================================');
  print('    Pruebas Unitarias Ejercicio 3');
  print('====================================');

  /* Grupo de Pruebas */
  /* Grupo 1 - Pruebas correctas */

  group('Grupo 1 - Pruebas correctas', (){
    test('Prueba 1 - Calculo costo viaje 100 alumnos o mas', (){
      print('Prueba 1: Calculo costo viaje con 100 alumnos o mas');
      //Triple AAA
      //Arrange - Preparar datos /Act- Ejecucion /Assert - Resultado
      
      //Arrange
      final numeroAlumnos = 150;
      
      print ('Datos de entrada --> numero de alumnos: $numeroAlumnos');
      
      //Act 
      final viaje = service.calcularCostoViaje(numeroAlumnos);
      print('Resultado obtenido --> costo por alumno: ${viaje.costoPorAlumno}, costo total: ${viaje.costoTotal}');
      
      //Assert
      expect(viaje.costoPorAlumno,
        closeTo(65.0, 0.001),
        reason: 'El costo por alumno debe ser 65.0 para 100+ alumnos',
      );
      expect(viaje.costoTotal,
        closeTo(9750.0, 0.001),
        reason: 'El costo total debe ser 150 * 65.0 = 9750.0',
      );
      print('Prueba 1 pasada');
    });

    test('Prueba 2 - Calculo costo viaje menos de 30 alumnos', (){
      print('Prueba 2: Calculo costo viaje con menos de 30 alumnos');
      //Triple AAA
      //Arrange - Preparar datos /Act- Ejecucion /Assert - Resultado

      //Arrange
      final numeroAlumnos = 20;

      print ('Datos de entrada --> numero de alumnos: $numeroAlumnos');

      //Act
      final viaje = service.calcularCostoViaje(numeroAlumnos);
      print('Resultado obtenido --> costo por alumno: ${viaje.costoPorAlumno}, costo total: ${viaje.costoTotal}');

      //Assert
      expect(viaje.costoTotal,
        closeTo(4000.0, 0.001),
        reason: 'El costo total debe ser fijo de 4000.0 para menos de 30 alumnos',
      );
      expect(viaje.costoPorAlumno,
        closeTo(200.0, 0.001),
        reason: 'El costo por alumno debe ser 4000.0 / 20 = 200.0',
      );
      print('Prueba 2 pasada');
    });
  });

 //GRUPO 2 PRUEBAS INCORRECTAS
 group('Grupo 2 - Pruebas incorrectas', (){
    test('Prueba 3 - Validacion numero de alumnos negativo', (){
      print('Prueba 3: Validacion con numero de alumnos negativo');
      //Triple AAA
      //Arrange - Preparar datos /Act- Ejecucion /Assert - Resultado
      
      //Arrange
      final inputAlumnos = '-5';
      
      print ('Datos de entrada --> input alumnos: $inputAlumnos');
      
      //Act 
      final esValido = service.validarNumeroAlumnos(inputAlumnos);
      print('Resultado obtenido --> es valido: $esValido');
      
      //Assert
      expect(esValido,
        isFalse,
        reason: 'No debe ser valido un numero negativo de alumnos',
      );
      print('Prueba 3 pasada');
    });

    test('Prueba 4 - Validacion entrada no numerica', (){
      print('Prueba 4: Validacion con entrada no numerica');
      //Triple AAA
      //Arrange - Preparar datos /Act- Ejecucion /Assert - Resultado

      //Arrange
      final inputAlumnos = 'abc';

      print ('Datos de entrada --> input alumnos: $inputAlumnos');

      //Act
      final esValido = service.validarNumeroAlumnos(inputAlumnos);
      print('Resultado obtenido --> es valido: $esValido');

      //Assert
      expect(esValido,
        isFalse,
        reason: 'No debe ser valido un texto no numerico',
      );
      print('Prueba 4 pasada');
    });
  });
}