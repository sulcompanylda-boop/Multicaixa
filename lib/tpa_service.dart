import 'package:flutter/services.dart';

class TpaService {
  static const MethodChannel _channel = MethodChannel('com.app.pagamento/tpa');

  static Future<void> imprimirTalao({
    required String valor,
    required String nomeEstabelecimento,
    required String nif,
    required String localidade,
    required String tpaId,
    required String dataHora,
    required String transacaoId,
    required String banco,
    required String cartaoMascarado,
  }) async {
    try {
      await _channel.invokeMethod('imprimirTalao', {
        'nome': nomeEstabelecimento,
        'nif': nif,
        'localidade': localidade,
        'tpaId': tpaId,
        'dataHora': dataHora,
        'transacaoId': transacaoId,
        'banco': banco,
        'cartao': cartaoMascarado,
        'valor': valor,
      });
    } on PlatformException catch (e) {
      print("Erro ao comunicar com o TPA: ${e.message}");
    }
  }
}
