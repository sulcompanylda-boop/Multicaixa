import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config.dart';
import 'tela_autorizacao_operacao.dart';

class TelaConfirmacaoPage extends StatelessWidget {
  // ✅ RECEBE OS DADOS DA TELA IBAN
  final Map<String, dynamic> dados;

  const TelaConfirmacaoPage({
    super.key,
    required this.dados,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ DADOS DINÂMICOS — Vêm da Tela IBAN!
    final ibanDestino = dados['ibanDestino'] ?? '';
    final beneficiario = dados['beneficiario'] ?? '';
    final valor = dados['valor'] ?? '0,00 Kz';
    final total = valor; // ✅ Total = Valor — sem acréscimos!

    return Scaffold(
        backgroundColor: Colors.white,
        // ✅ CABEÇALHO LARANJA COM LOGO — IGUAL À IMAGEM
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 249, 143, 30),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: Image.asset(
            'assets/logo.topo.completo.png.png',
            height: 40,
            fit: BoxFit.contain,
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // ✅ TÍTULO
                  Text(
                    'TRANSFERÊNCIA IBAN',
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 222, 166, 96),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // ✅ MONTANTE — DINÂMICO
                  Text(
                    valor,
                    style: GoogleFonts.robotoFlex(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'MONTANTE',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 229, 172, 103),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ✅ IBAN — DINÂMICO
                  Text(
                    ibanDestino,
                    style: GoogleFonts.robotoFlex(
                      fontSize: 16,
                      letterSpacing: 0.5,
                      color: const Color.fromARGB(255, 121, 121, 121),
                    ).copyWith(
                      fontVariations: const [
                        FontVariation('wght', 100), // <--- Ajuste manual fino
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'IBAN',
                    style: GoogleFonts.robotoFlex(
                      fontSize: 16,
                      color: Color.fromARGB(255, 229, 172, 103),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // ✅ TITULAR / BENEFICIÁRIO — DINÂMICO
                  Text(
                    beneficiario,
                    style: GoogleFonts.robotoFlex(
                      fontSize: 18,
                      color: const Color.fromARGB(255, 121, 121, 121),
                    ).copyWith(
                      fontVariations: const [
                        FontVariation('wght', 100), // <--- Ajuste manual fino
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'TITULAR',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color.fromARGB(255, 229, 172, 103),
                    ),
                  ),

                  const SizedBox(height: 150),

                  // ✅ CUSTO + TOTAL — DINÂMICO
                  const Divider(thickness: 1, height: 1),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 30),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text('Custo',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Color.fromARGB(255, 121, 121, 121))),
                            Text('Isento',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Color.fromARGB(255, 121, 121, 121))),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total',
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.bold)),
                            Text('$total',
                                style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontSize: 14,
                                    color: Color.fromARGB(255, 93, 92, 92),
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Divider(thickness: 1),

                  const SizedBox(height: 30),

                  // ✅ BOTÕES — CANCELAR + CONFIRMAR
                  Row(children: [
                    // CANCELAR
                    Expanded(
                      child: SizedBox(
                        height: 30,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromARGB(255, 140, 139, 139),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Cancelar',
                            style: TextStyle(fontSize: 14, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
// CONFIRMAR -> VAI PARA O PIN COM TODOS OS DADOS!
                    Expanded(
                      child: SizedBox(
                        height: 30,
                        child: ElevatedButton(
                          onPressed: () {
                            // Imprime no console tudo o que está a chegar para ver a chave exata
                            print("CONTEÚDO DE DADOS: $dados");

                            // Procura o valor nas chaves mais comuns (valor, montante, quantia)
                            dynamic valorBruto = dados['valor'] ??
                                dados['montante'] ??
                                dados['quantia'] ??
                                '0';

                            // Limpa o texto tirando Kz, espaços e pontos
                            String valorTexto = valorBruto
                                .toString()
                                .replaceAll('Kz', '')
                                .replaceAll(' ', '')
                                .replaceAll('.', '')
                                .replaceAll(',', '.')
                                .trim();

                            double valorTransferencia =
                                double.tryParse(valorTexto) ?? 0.0;

                            print(
                                "VALOR CONVERTIDO PARA DÉBITO: $valorTransferencia");

                            // Executa o débito no config.dart
                            ConfigApp.debitarSaldo(valorTransferencia);

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const TelaAutorizacaoOperacao(),
                                settings: RouteSettings(arguments: dados),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromARGB(255, 220, 165, 83),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Confirmar',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 184, 28, 28),
                            ),
                          ),
                        ),
                      ),
                    )
                  ])
                ])));
  }
}
