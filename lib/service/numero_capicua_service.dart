import '../model/numero_capicua.dart';

class NumeroCapicuaService {
  
  NumeroCapicua verificarCapicua(int numero) {
    String numeroString = numero.toString();
    String numeroInvertido = invertirNumero(numeroString);
    bool esCapicua = numeroString == numeroInvertido;

    return NumeroCapicua(
      numeroOriginal: numero,
      numeroOriginalString: numeroString,
      numeroInvertidoString: numeroInvertido,
      esCapicua: esCapicua,
    );
  }

  String invertirNumero(String numeroString) {
    String numeroInvertido = '';
    for (int i = numeroString.length - 1; i >= 0; i--) {
      numeroInvertido = numeroInvertido + numeroString[i];
    }
    return numeroInvertido;
  }

  bool validarNumero(String input) {
    if (input.trim().isEmpty) {
      return false;
    }
    
    try {
      int numero = int.parse(input);
      return numero >= 0;
    } catch (e) {
      return false;
    }
  }

  String obtenerMensajeError(String input) {
    if (input.trim().isEmpty) {
      return 'Por favor ingresa un numero';
    }
    
    try {
      int numero = int.parse(input);
      if (numero < 0) {
        return 'Por favor ingresa un numero positivo';
      }
    } catch (e) {
      return 'Por favor ingresa un numero valido';
    }
    
    return '';
  }

  List<String> obtenerEjemplos() {
    return [
      '121 (se lee igual: 1-2-1)',
      '1331 (se lee igual: 1-3-3-1)',
      '12321 (se lee igual: 1-2-3-2-1)',
      '7 (un solo digito siempre es capicua)',
    ];
  }
}