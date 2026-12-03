import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'tela_confirmar_pagamento.dart';
import 'payment_parser.dart';

class TelaPagamentosQR extends StatelessWidget {
  const TelaPagamentosQR({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. Topo Laranja Express com a imagem dos assets
          Container(
            color: const Color.fromARGB(255, 249, 143, 30),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 8,
              bottom: 12,
              left: 16,
              right: 16,
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Center(
                    child: SizedBox(
                      height: 38,
                      child: Image.asset(
                        'assets/logo.topo.completo.png.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),

          // 2. Barra Branca com o título PAGAR
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: const Text(
              "PAGAR",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFF39C12),
                fontWeight: FontWeight.bold,
                fontSize: 20,
                letterSpacing: 1,
              ),
            ),
          ),

          // 3. Leitor de QR Code a ocupar o resto da câmara
          Expanded(
            child: MobileScanner(
              onDetect: (capture) {
                final List<Barcode> barcodes = capture.barcodes;
                for (final barcode in barcodes) {
                  final String? code = barcode.rawValue;
                  if (code != null) {
                    try {
                      // 1. Converte o texto do QR Code usando o parser
                      PaymentDetails detalhes = PaymentParser.parseCPMXV(code);

                      // 2. Navega passando os dados reais extraídos
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TelaConfirmarPagamento(
                            valorCompra: detalhes.value.toStringAsFixed(2),
                            nomeEstabelecimento: "EMIS MULTICAIXA",
                            nif: "000000000",
                            localidade: "Luanda",
                            tpaId: detalhes.terminalId,
                            dataHora: "2026-09-21 18:11",
                            transacaoId: detalhes.checksum,
                            banco: "Multicaixa",
                            cartaoMascarado: "**** **** **** 1234",
                          ),
                        ),
                      );

                      break; // Para o loop após encontrar e processar o código válido
                    } catch (e) {
                      debugPrint("Erro ao processar QR Code: $e");
                    }
                  }
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
