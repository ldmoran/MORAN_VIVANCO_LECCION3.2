import 'package:flutter/material.dart';
import '../model/numero_capicua.dart';
import '../service/numero_capicua_service.dart';

class NumeroCapicuaController extends ChangeNotifier {
  final NumeroCapicuaService _service = NumeroCapicuaService();
  
  NumeroCapicua? _numeroCapicua;
  String _mensajeError = '';
  bool _calculado = false;

  NumeroCapicua? get numeroCapicua => _numeroCapicua;
  String get mensajeError => _mensajeError;
  bool get calculado => _calculado;

  void verificarCapicua(String inputNumero) {
    _mensajeError = '';
    _calculado = false;
    _numeroCapicua = null;

    if (!_service.validarNumero(inputNumero)) {
      _mensajeError = _service.obtenerMensajeError(inputNumero);
      notifyListeners();
      return;
    }

    int numero = int.parse(inputNumero);
    _numeroCapicua = _service.verificarCapicua(numero);
    _calculado = true;
    
    notifyListeners();
  }

  void limpiar() {
    _numeroCapicua = null;
    _mensajeError = '';
    _calculado = false;
    notifyListeners();
  }

  bool tieneError() {
    return _mensajeError.isNotEmpty;
  }

  List<String> obtenerEjemplos() {
    return _service.obtenerEjemplos();
  }

  String obtenerResultadoTexto() {
    if (_numeroCapicua == null) return '';
    
    if (_numeroCapicua!.esCapicua) {
      return 'El numero es CAPICUA';
    } else {
      return 'El numero NO es capicua';
    }
  }
}