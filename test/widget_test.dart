// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import '../lib/view/ejercicio3_screen.dart';
import '../lib/view/ejercicio4_screen.dart';

void main (){
  print('====================================');
  print('         Pruebas de Widget');
  print('====================================');

    //PRUEBA 1 - EJERCICIO 3
  testWidgets('W1 - Render de pantalla Ejercicio 3', (tester) async {
    print(' \n W1 - Render de pantalla Ejercicio 3');
    await tester.pumpWidget(MaterialApp(home: Ejercicio3Screen()));
    expect(find.text('Ejercicio 3: Viaje Escolar'), findsOneWidget);
    expect(find.text('Calculadora de Viaje Escolar'), findsOneWidget);
    print('W1 - Pantalla Ejercicio 3 renderizada correctamente');
  });

    //PRUEBA 2 - EJERCICIO 4
  testWidgets('W2 - Render de pantalla Ejercicio 4', (tester) async {
    print(' \n W2 - Render de pantalla Ejercicio 4');
    await tester.pumpWidget(MaterialApp(home: Ejercicio4Screen()));
    expect(find.text('Ejercicio 4: Numero Capicua'), findsOneWidget);
    expect(find.text('Verificador de Numero Capicua'), findsOneWidget);
    print('W2 - Pantalla Ejercicio 4 renderizada correctamente');
  });

    //PRUEBA 3 - CAMPOS VISIBLES EJERCICIO 3
  testWidgets('W3 - Campos visibles Ejercicio 3', (tester) async {
    print(' \n W3 - Campos visibles en pantalla Ejercicio 3');
    await tester.pumpWidget(MaterialApp(home: Ejercicio3Screen()));
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Calcular'), findsOneWidget);
    expect(find.text('Limpiar'), findsOneWidget);
    print('W3 - Campos visibles correctamente en Ejercicio 3');
  });

    //PRUEBA 4 - CAMPOS VISIBLES EJERCICIO 4
  testWidgets('W4 - Campos visibles Ejercicio 4', (tester) async {
    print(' \n W4 - Campos visibles en pantalla Ejercicio 4');
    await tester.pumpWidget(MaterialApp(home: Ejercicio4Screen()));
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Verificar'), findsOneWidget);
    expect(find.text('Limpiar'), findsOneWidget);
    print('W4 - Campos visibles correctamente en Ejercicio 4');
  });

    //PRUEBA 5 - FUNCIONALIDAD EJERCICIO 3
  testWidgets('W5 - Funcionalidad calculo Ejercicio 3', (tester) async {
    print(' \n W5 - Funcionalidad calculo Ejercicio 3');

    await tester.pumpWidget(MaterialApp(home: Ejercicio3Screen()));
    await tester.enterText(find.byType(TextField), '100');
    await tester.tap(find.text('Calcular'));
    await tester.pump();
    
    expect(find.text('Resultado'), findsOneWidget);
    print('W5 - Calculo funcionando correctamente');
  });

    //PRUEBA 6 - FUNCIONALIDAD EJERCICIO 4
  testWidgets('W6 - Funcionalidad verificacion Ejercicio 4', (tester) async {
    print(' \n W6 - Funcionalidad verificacion Ejercicio 4');

    await tester.pumpWidget(MaterialApp(home: Ejercicio4Screen()));
    await tester.enterText(find.byType(TextField), '121');
    await tester.tap(find.text('Verificar'));
    await tester.pump();
    
    expect(find.text('Resultado'), findsOneWidget);
    print('W6 - Verificacion funcionando correctamente');
  });
}
