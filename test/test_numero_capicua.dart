import 'package:flutter_test/flutter_test.dart';
import '../lib/service/numero_capicua_service.dart';

/* Metodo principal */
void main(){
  //Instanciar para poder hacer pruebas, en este caso numero capicua service
  final service = NumeroCapicuaService();

  print('====================================');
  print('    Pruebas Unitarias Ejercicio 4');
  print('====================================');

  /* Grupo de Pruebas */
  /* Grupo 1 - Pruebas correctas */

  group('Grupo 1 - Pruebas correctas', (){
    test('Prueba 1 - Verificar numero capicua verdadero', (){
      print('Prueba 1: Verificar numero capicua verdadero');
      //Triple AAA
      //Arrange - Preparar datos /Act- Ejecucion /Assert - Resultado
      
      //Arrange
      final numero = 121;
      
      print ('Datos de entrada --> numero: $numero');
      
      //Act 
      final resultado = service.verificarCapicua(numero);
      print('Resultado obtenido --> es capicua: ${resultado.esCapicua}, original: ${resultado.numeroOriginalString}, invertido: ${resultado.numeroInvertidoString}');
      
      //Assert
      expect(resultado.esCapicua,
        isTrue,
        reason: 'El numero 121 debe ser capicua',
      );
      expect(resultado.numeroOriginalString,
        equals('121'),
        reason: 'El numero original debe ser "121"',
      );
      expect(resultado.numeroInvertidoString,
        equals('121'),
        reason: 'El numero invertido debe ser "121"',
      );
      print('Prueba 1 pasada');
    });

    test('Prueba 2 - Verificar numero no capicua', (){
      print('Prueba 2: Verificar numero no capicua');
      //Triple AAA
      //Arrange - Preparar datos /Act- Ejecucion /Assert - Resultado

      //Arrange
      final numero = 1234;

      print ('Datos de entrada --> numero: $numero');

      //Act
      final resultado = service.verificarCapicua(numero);
      print('Resultado obtenido --> es capicua: ${resultado.esCapicua}, original: ${resultado.numeroOriginalString}, invertido: ${resultado.numeroInvertidoString}');

      //Assert
      expect(resultado.esCapicua,
        isFalse,
        reason: 'El numero 1234 no debe ser capicua',
      );
      expect(resultado.numeroOriginalString,
        equals('1234'),
        reason: 'El numero original debe ser "1234"',
      );
      expect(resultado.numeroInvertidoString,
        equals('4321'),
        reason: 'El numero invertido debe ser "4321"',
      );
      print('Prueba 2 pasada');
    });
  });

 //GRUPO 2 PRUEBAS INCORRECTAS
 group('Grupo 2 - Pruebas incorrectas', (){
    test('Prueba 3 - Validacion numero negativo', (){
      print('Prueba 3: Validacion con numero negativo');
      //Triple AAA
      //Arrange - Preparar datos /Act- Ejecucion /Assert - Resultado
      
      //Arrange
      final inputNumero = '-123';
      
      print ('Datos de entrada --> input numero: $inputNumero');
      
      //Act 
      final esValido = service.validarNumero(inputNumero);
      print('Resultado obtenido --> es valido: $esValido');
      
      //Assert
      expect(esValido,
        isFalse,
        reason: 'No debe ser valido un numero negativo',
      );
      print('Prueba 3 pasada');
    });

    test('Prueba 4 - Validacion entrada vacia', (){
      print('Prueba 4: Validacion con entrada vacia');
      //Triple AAA
      //Arrange - Preparar datos /Act- Ejecucion /Assert - Resultado

      //Arrange
      final inputNumero = '';

      print ('Datos de entrada --> input numero: "$inputNumero"');

      //Act
      final esValido = service.validarNumero(inputNumero);
      print('Resultado obtenido --> es valido: $esValido');

      //Assert
      expect(esValido,
        isFalse,
        reason: 'No debe ser valido un input vacio',
      );
      print('Prueba 4 pasada');
    });
  });
}