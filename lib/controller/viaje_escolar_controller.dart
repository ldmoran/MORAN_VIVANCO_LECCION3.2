import 'package:flutter/material.dart';
import '../model/viaje_escolar.dart';
import '../service/viaje_escolar_service.dart';

class ViajeEscolarController extends ChangeNotifier {
  final ViajeEscolarService _service = ViajeEscolarService();
  
  ViajeEscolar? _viajeEscolar;
  String _mensajeError = '';
  bool _calculado = false;

  ViajeEscolar? get viajeEscolar => _viajeEscolar;
  String get mensajeError => _mensajeError;
  bool get calculado => _calculado;

  void calcularCosto(String inputAlumnos) {
    _mensajeError = '';
    _calculado = false;
    _viajeEscolar = null;

    if (!_service.validarNumeroAlumnos(inputAlumnos)) {
      _mensajeError = _service.obtenerMensajeError(inputAlumnos);
      notifyListeners();
      return;
    }

    int numeroAlumnos = int.parse(inputAlumnos);
    _viajeEscolar = _service.calcularCostoViaje(numeroAlumnos);
    _calculado = true;
    
    notifyListeners();
  }

  void limpiar() {
    _viajeEscolar = null;
    _mensajeError = '';
    _calculado = false;
    notifyListeners();
  }

  bool tieneError() {
    return _mensajeError.isNotEmpty;
  }
}