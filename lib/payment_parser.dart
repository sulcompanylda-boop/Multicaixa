class PaymentDetails {
  final String terminalId;
  final double value;
  final String checksum;

  PaymentDetails(
      {required this.terminalId, required this.value, required this.checksum});
}

class PaymentParser {
  static PaymentDetails parseCPMXV(String rawData) {
    if (!rawData.startsWith('CPMXV')) {
      throw Exception('Este QR Code não é compatível com o sistema CPMXV');
    }

    // 1. Extrair ID do Terminal (Posição 5 até 17)
    String tpaId = rawData.substring(5, 17);

    // 2. Extrair Valor (Os 12 dígitos antes dos últimos 16 da assinatura)
    // Pegamos a string, removemos os últimos 16 (checksum) e pegamos os 12 anteriores
    String valueRaw =
        rawData.substring(rawData.length - 28, rawData.length - 16);

    // Converter '000000050000' para 500.00
    double amount = double.parse(valueRaw) / 100;

    // 3. Extrair Assinatura (Últimos 16 caracteres)
    String signature = rawData.substring(rawData.length - 16);

    return PaymentDetails(
      terminalId: tpaId,
      value: amount,
      checksum: signature,
    );
  }
}
