import 'package:flutter/material.dart';
import 'config.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tpa_service.dart'; // Importa a ponte de comunicação com o TPA

class TelaConfirmarPagamento extends StatelessWidget {
  final String valorCompra;
  final String nomeEstabelecimento;
  final String nif;
  final String localidade;
  final String tpaId;
  final String dataHora;
  final String transacaoId;
  final String banco;
  final String cartaoMascarado;

  const TelaConfirmarPagamento({
    super.key,
    required this.valorCompra,
    required this.nomeEstabelecimento,
    required this.nif,
    required this.localidade,
    required this.tpaId,
    required this.dataHora,
    required this.transacaoId,
    required this.banco,
    required this.cartaoMascarado,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 249, 143, 30),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset(
          'assets/logo.topo.completo.png.png',
          height: 32,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Text(
              'COMPRA',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 246, 159, 53),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 16),

            // Cartão
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  ConfigApp.caminhoCartao,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 10),
            Text(
              ConfigApp.cartaoAtual.id,
              style: GoogleFonts.montserrat(
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Predefinido - Compras Online",
              style: TextStyle(color: Color(0xFFF39C12), fontSize: 12),
            ),

            const SizedBox(height: 40),

            // Valor extraído do QR Code da TPA
            Text(
              "$valorCompra Kz",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 40),

            // Botões Inferiores (Cancelar e Pagar)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[400],
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        "Cancelar",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF962D22),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () async {
                        // 1. Dispara a impressão no TPA usando os dados dinâmicos recebidos
                        await TpaService.imprimirTalao(
                          valor: "$valorCompra Kz",
                          nomeEstabelecimento: nomeEstabelecimento,
                          nif: nif,
                          localidade: localidade,
                          tpaId: tpaId,
                          dataHora: dataHora,
                          transacaoId: transacaoId,
                          banco: banco,
                          cartaoMascarado: cartaoMascarado,
                        );

                        // 2. Navega para a tela de sucesso levando os dados necessários
                        if (context.mounted) {
                          Navigator.pushReplacementNamed(
                            context,
                            '/sucesso',
                            arguments: {'valor': valorCompra},
                          );
                        }
                      },
                      child: const Text(
                        "Pagar",
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
