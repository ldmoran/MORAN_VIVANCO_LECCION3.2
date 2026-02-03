import 'package:flutter/material.dart';
import '../controller/viaje_escolar_controller.dart';

class Ejercicio3Screen extends StatefulWidget {
  @override
  _Ejercicio3ScreenState createState() => _Ejercicio3ScreenState();
}

class _Ejercicio3ScreenState extends State<Ejercicio3Screen> {
  final TextEditingController _alumnosController = TextEditingController();
  late ViajeEscolarController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ViajeEscolarController();
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _alumnosController.dispose();
    super.dispose();
  }

  void _calcularCosto() {
    _controller.calcularCosto(_alumnosController.text);
  }

  void _limpiarCampos() {
    _alumnosController.clear();
    _controller.limpiar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicio 3: Viaje Escolar'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Calculadora de Viaje Escolar',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[700],
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Ingrese el numero de alumnos para calcular el costo del viaje:',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 20),
                    TextField(
                      controller: _alumnosController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Numero de Alumnos',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: Icon(Icons.group, color: Colors.green),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _calcularCosto,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              'Calcular',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _limpiarCampos,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[600],
                              padding: EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              'Limpiar',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            if (_controller.tieneError() || _controller.calculado)
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: _controller.calculado ? Colors.green[50] : Colors.red[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: _controller.calculado ? Colors.green : Colors.red,
                    width: 1,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _controller.calculado ? Icons.check_circle : Icons.error,
                            color: _controller.calculado ? Colors.green : Colors.red,
                          ),
                          SizedBox(width: 10),
                          Text(
                            _controller.calculado ? 'Resultado' : 'Error',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: _controller.calculado ? Colors.green[700] : Colors.red[700],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      if (_controller.calculado) ...[
                        _buildResultRow('Numero de Alumnos:', _controller.viajeEscolar!.numeroAlumnos.toString()),
                        _buildResultRow('Costo por Alumno:', '\$${_controller.viajeEscolar!.costoPorAlumno.toStringAsFixed(2)}'),
                        _buildResultRow('Costo Total del Viaje:', '\$${_controller.viajeEscolar!.costoTotal.toStringAsFixed(2)}'),
                        SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.green[100],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            _controller.viajeEscolar!.explicacion,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.green[800],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ] else ...[
                        Text(
                          _controller.mensajeError,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.red[700],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.green[700],
            ),
          ),
        ],
      ),
    );
  }
}