import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class TelaComprovativoExpress extends StatelessWidget {
  final double montante;
  final String destinatario;
  final String ordenante;
  final String mensagem;

  const TelaComprovativoExpress({
    super.key,
    required this.montante,
    required this.destinatario,
    required this.ordenante,
    required this.mensagem,
  });

  @override
  Widget build(BuildContext context) {
    // Formatação de data e hora atual (ex: 2026-09-17 12:32:15)
    final String dataHoraFormatada =
        DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

    // Formatação do montante (ex: 100,00 Kz)
    final String montanteFormatado =
        '${montante.toStringAsFixed(2).replaceAll('.', ',')} Kz';

    // Geração de um número de transação aleatório simulado
    final String numTransaccao =
        (1000000 + DateTime.now().millisecondsSinceEpoch % 9000000).toString();

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Comprovativo Digital',
          style: TextStyle(
              color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // CABEÇALHO DO COMPROVATIVO
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Digitally signed by\nmulicaixaexpress.co.ao\nDate: $dataHoraFormatada WAT',
                      style: const TextStyle(
                          fontSize: 8, color: Colors.grey, height: 1.2),
                    ),
                    // Logotipo do Banco (podes substituir pelo teu asset se tiveres)
                    const Text(
                      'ATLANTICO',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF003366)),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Center(
                  child: Text(
                    'Comprovativo Digital',
                    style: GoogleFonts.robotoFlex(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFFD38B26),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Divider(color: Colors.grey, thickness: 0.5),
                const SizedBox(height: 12),

                // SUBTÍTULO
                const Center(
                  child: Text(
                    'Detalhe da operação realizada através do canal MULTICAIXA Express.',
                    style: TextStyle(fontSize: 10, color: Colors.black54),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 25),

                // CORPO DOS DETALHES (Linha a linha com barra vermelha/laranja lateral)
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Container(
                        width: 3,
                        color: const Color(0xFFD38B26),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          children: [
                            _linhaDetalhe('Data - Hora', dataHoraFormatada),
                            _linhaDetalhe('Operação', 'Transferência Express'),
                            _linhaDetalhe(
                                'Nº de Telemóvel Destinatário', destinatario),
                            _linhaDetalhe('Montante', montanteFormatado),
                            _linhaDetalhe('Comissão', '-'),
                            _linhaDetalhe('Imposto', '-'),
                            _linhaDetalhe('Total', montanteFormatado),
                            _linhaDetalhe('Transacção', numTransaccao),
                            _linhaDetalhe(
                                'Mensagem', mensagem.isEmpty ? '-' : mensagem),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // RODAPÉ INSTITUCIONAL
                const Center(
                  child: Text(
                    'Banco Millennium Atlântico\nTenha a conta activa. Actualize os dados',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87),
                  ),
                ),
                const SizedBox(height: 15),

                // CAIXA CINZENTA DE APOIO AO CLIENTE
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFEBEB),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    children: const [
                      Text(
                        'Caso necessite de obter alguma informação, contacte por favor a nossa linha de apoio MULTICAIXA (24h)\n(+244) 222 641 840 | 923 168 840',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 8.5, color: Colors.black87, height: 1.3),
                      ),
                      Divider(color: Colors.grey, thickness: 0.5),
                      Text(
                        'Conta: 005500006104038610136|500294*****5788',
                        style: TextStyle(fontSize: 8.5, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _linhaDetalhe(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            titulo,
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.black87),
          ),
          Text(
            valor,
            style: const TextStyle(fontSize: 11, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
