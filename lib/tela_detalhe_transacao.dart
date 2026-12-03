import 'package:flutter/material.dart';
import 'config.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tela_transferencia_express.dart';
import 'tela_transferencia_iban.dart';

class TelaDetalheTransacao extends StatelessWidget {
  final TransacaoModel transacao;

  const TelaDetalheTransacao({super.key, required this.transacao});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 249, 143, 30),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: Color.fromARGB(255, 20, 20, 20), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Center(
          child: Image.asset(
            'assets/logo.topo.completo.png.png',
            height: 34,
            errorBuilder: (context, error, stackTrace) => const Text(
              '',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        actions: const [SizedBox(width: 48)],
      ),
      body: Column(children: [
        // TÍTULO DA SECÇÃO
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 10),
          color: Color.fromARGB(255, 249, 249, 249),
          child: Center(
            child: Text(
              'DETALHE DA TRANSFERÊNCIA',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(237, 158, 74, 1),
                letterSpacing: 1,
              ),
            ),
          ),
        ),
        const Divider(height: 1, thickness: 1, color: Color(0xFFE0E0E0)),

        // CONTEÚDO SCROLLÁVEL
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              // CARTÃO E NÚMERO
              // CARTÃO E NÚMERO
// CARTÃO E NÚMERO
              Row(
                children: [
                  SizedBox(
                    width: 72,
                    height: 46,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset(
                        (transacao.tipo.contains('Express') ||
                                transacao.tipo == 'Transf. Express')
                            ? "assets/cartao.sol.png.jpeg" // Ou o caminho exato da imagem do Atlântico
                            : "assets/cartao.bpc.png.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                  Text(
                    transacao.cartaoUsado,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 158, 158, 158),
                    ),
                  ),
                ],
              ),

              const Divider(height: 20, thickness: 1, color: Color(0xFFE0E0E0)),

              // TABELA COM LINHA VERTICAL CONTÍNUA E ALINHAMENTO INTERNO
              Table(
                columnWidths: const {
                  0: IntrinsicColumnWidth(),
                  1: FlexColumnWidth(),
                },
                border: const TableBorder(
                  verticalInside: BorderSide(
                    color: Color.fromARGB(255, 247, 178, 108),
                    width: 0.5,
                  ),
                ),
                children: [
                  _buildTableRow("Data-Hora", transacao.dataHora),
                  _buildTableRow(
                      "Montante (Kz)",
                      transacao.montante
                          .replaceAll(' kz', '')
                          .replaceAll(' kz', '')
                          .trim()),
                  _buildTableRow("Custo (Kz)", transacao.custo),
                  _buildTableRow(
                      "Total (kz)",
                      transacao.total
                          .replaceAll(' kz', '')
                          .replaceAll('  kz', '')
                          .trim()),
                  _buildTableRow("Estado", transacao.estado),
                  _buildTableRow("Transacção", transacao.transaccaoId),
                  // Verificação dinâmica dos rótulos e valores para Express vs IBAN
                  if (transacao.tipo.contains('Express') ||
                      transacao.tipo == 'Transf. Express') ...[
                    _buildTableRow("Destinatário",
                        transacao.destinatario ?? transacao.ibanDestino ?? ''),
                    _buildTableRow("Mensagem",
                        transacao.mensagem ?? transacao.nomeDestino ?? ''),
                  ] else ...[
                    _buildTableRow("IBAN Dest.", transacao.ibanDestino ?? ''),
                    _buildTableRow("Nome Dest.", transacao.nomeDestino ?? ''),
                  ],
                ],
              ),

              const SizedBox(height: 44),

              // LINK REUTILIZAR DADOS
              Center(
                child: GestureDetector(
                  onTap: () {
                    if (transacao.tipo == 'Transf. Express') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const TelaTransferenciaExpress(),
                          settings: RouteSettings(
                            arguments: {
                              'destinatario': transacao.destinatario ??
                                  transacao.ibanDestino ??
                                  '',
                              'mensagem': transacao.mensagem ??
                                  transacao.nomeDestino ??
                                  '',
                              'montante': transacao.montante,
                            },
                          ),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TelaTransferenciaIBAN(),
                          settings: RouteSettings(
                            arguments: {
                              'iban': transacao.ibanDestino ?? '',
                              'nome': transacao.nomeDestino ?? '',
                              'montante': transacao.montante,
                            },
                          ),
                        ),
                      );
                    }
                  },
                  child: Text(
                    'Utilizar novamente dados de transferência',
                    style: GoogleFonts.inter(
                      color: const Color.fromARGB(
                          255, 232, 169, 98), // Cor do teu link
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 35),

              // BOTÕES CIRCULARES INFERIORES
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildBotaoInferior(Icons.star_border, 'Favorito\n'),
                  _buildBotaoInferior(
                      Icons.email_outlined, 'Enviar\npor email'),
                  _buildBotaoInferior(
                      Icons.share_outlined, 'Guardar e\npartilhar'),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),

        // RODAPÉ FIXO DE PAGINAÇÃO
        const Divider(height: 1, thickness: 1, color: Color(0xFFE0E0E0)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Icon(Icons.arrow_back_ios,
                  size: 12, color: Color.fromARGB(255, 232, 144, 43)),
              Text(
                '3 de 30',
                style: TextStyle(
                  color: Color.fromARGB(255, 158, 158, 158),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Icon(Icons.arrow_forward_ios,
                  size: 14, color: Color.fromARGB(255, 232, 144, 43)),
            ],
          ),
        ),
      ]),
    );
  }

  // LINHA DA TABELA COM ALINHAMENTO DE DENTRO PARA FORA JUNTO À LINHA
  TableRow _buildTableRow(String label, String valor) {
    return TableRow(
      children: [
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.only(right: 8.0, top: 5.0, bottom: 5.0),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                label,
                style: const TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ),
        ),
        TableCell(
          verticalAlignment: TableCellVerticalAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0, top: 5.0, bottom: 5.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                valor,
                style: const TextStyle(
                  color: Color.fromARGB(255, 181, 181, 181),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBotaoInferior(IconData icone, String texto) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
                color: const Color.fromARGB(255, 232, 144, 43), width: 1.5),
          ),
          child: Icon(icone,
              color: const Color.fromARGB(255, 232, 144, 43), size: 12),
        ),
        const SizedBox(height: 2),
        Text(
          texto,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color.fromARGB(255, 232, 144, 43),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
