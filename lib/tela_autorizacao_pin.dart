import 'package:flutter/material.dart';
import 'tela_sucesso_transferencia.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config.dart'; // Importa a variável saldoFormatado
import 'notification_service.dart';
import 'spinner_carregamento.dart';

class TelaAutorizacaoPin extends StatefulWidget {
  const TelaAutorizacaoPin({super.key});

  @override
  State<TelaAutorizacaoPin> createState() => _TelaAutorizacaoPINState();
}

class _TelaAutorizacaoPINState extends State<TelaAutorizacaoPin> {
  String _pin = '';
  static const int _tamanhoMax = 6;

  // ✅ ADICIONAR DÍGITO — VERIFICA E AVANÇA AUTOMATICAMENTE!
  void _adicionarDigito(String digito) {
    if (_pin.length >= _tamanhoMax) return;
    setState(() => _pin += digito);

    // 🎯 AQUI — 6 DÍGITOS → AVANÇA AUTOMÁTICO! SEM BOTÃO!
    if (_pin.length == _tamanhoMax) {
      _irParaSucesso();
    }
  }
  // 1. Obtém os dados passados da tela de confirmação (onde o valor digitado está guardado)

  // ✅ APAGAR DÍGITO
  void _apagarUltimo() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  // ✅ NAVEGAÇÃO — MESMO PADRÃO MaterialPageRoute DO TEU APP!
  Future<void> _irParaSucesso() async {
    final dadosDaConfirmacao =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ??
            {};

    await mostrarSpinner(context, segundos: 10);
    if (!mounted) return;

    final valorTransferido = dadosDaConfirmacao['valor'] ?? '0,00';

    final agora = DateTime.now();
    final dataFormatada =
        "${agora.day.toString().padLeft(2, '0')}-${agora.month.toString().padLeft(2, '0')}-${agora.year}";

    ConfigApp.cartaoAtual.listaMovimentos.insert(
        0,
        MovimentosModel(
          data: dataFormatada,
          descricao: "MB-Trans p/NI",
          montante: "-$valorTransferido ",
        ));
    NotificationService.exibirNotificacao(
      titulo: 'Transferência Bancária',
      corpo:
          'Transferência de ${valorTransferido.replaceAll('Kz', '').trim()} (Kz) efectuada com sucesso',
    );

    // 2. Registo detalhado para a Actividade e Detalhes
    HistoricoTransacoes.adicionarTransacao(
      TransacaoModel(
        dataHora:
            "$dataFormatada ${agora.hour.toString().padLeft(2, '0')}:${agora.minute.toString().padLeft(2, '0')}",
        tipo: 'Transferência',
        montante: valorTransferido,
        custo: dadosDaConfirmacao['custo'] ?? 'Isento',
        total: valorTransferido,
        estado: 'Sucesso',
        transaccaoId: DateTime.now()
            .millisecondsSinceEpoch
            .toString()
            .substring(5), // Gera um ID único baseado no timestamp
        ibanDestino: dadosDaConfirmacao['iban'] ??
            dadosDaConfirmacao['conta'] ??
            dadosDaConfirmacao['ibanDestino'] ??
            'IBAN não especificado',
        nomeDestino: dadosDaConfirmacao['nome'] ??
            dadosDaConfirmacao['beneficiario'] ??
            dadosDaConfirmacao['nomeDestinatario'] ??
            'Beneficiário',
        cartaoUsado: dadosDaConfirmacao['cartao'] ??
            dadosDaConfirmacao['cartaoUsado'] ??
            '5002 90******993 5',
      ),
    );

    final args = dadosDaConfirmacao;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            TelaSucessoTransferencia(dadosTransferencia: args),
        settings: RouteSettings(arguments: args),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 🔶 Topo laranja
          Container(
            color: const Color.fromARGB(255, 249, 143, 30),
            padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 10, bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/logo.topo.completo.png.png',
                  height: 50,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.image, size: 47, color: Colors.white),
                ),
                const SizedBox(width: 8),
                const Text('',
                    style: TextStyle(
                        fontSize: 28,
                        color: Color(0xFFB81C1C),
                        fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          // 📄 CONTEÚDO
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const SizedBox(height: 15),

                  // 📌 TÍTULO
                  Text(
                    "AUTORIZAÇÃO DA OPERAÇÃO",
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 234, 167, 67),
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // 📌 SUBTÍTULO
                  const Text(
                    "INSIRA O PIN DO SERVIÇO MULTICAIXA EXPRESS",
                    style: TextStyle(
                        fontSize: 9, color: Color.fromARGB(255, 136, 136, 136)),
                  ),
                  const SizedBox(height: 20),

                  // ⚫ 6 PONTINHOS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(6, (index) {
                      bool preenchido = index < _pin.length;
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        width: 9,
                        height: 15,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: preenchido
                              ? const Color.fromARGB(255, 142, 140, 140)
                              : Colors.grey.shade400,
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 30),

                  // ⌨️ TECLADO — EXATAMENTE IGUAL À IMAGEM!
                  // Linha 1 — 1 2 3
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _botaoTeclado('1'),
                      const SizedBox(width: 15),
                      _botaoTeclado('2'),
                      const SizedBox(width: 15),
                      _botaoTeclado('3'),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _botaoTeclado('4'),
                      const SizedBox(width: 15),
                      _botaoTeclado('5'),
                      const SizedBox(width: 15),
                      _botaoTeclado('6'),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _botaoTeclado('7'),
                      const SizedBox(width: 15),
                      _botaoTeclado('8'),
                      const SizedBox(width: 15),
                      _botaoTeclado('9'),
                    ],
                  ),

                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width:
                            38, // ✅ Mesma largura do botão → DEL alinha com 7
                        child: _botaoTecladoDel(),
                      ),
                      const SizedBox(width: 16), // ✅ Espaço IGUAL entre botões
                      SizedBox(
                        width: 36, // ✅ Mesma largura do botão → 0 alinha com 8
                        child: _botaoTeclado('0'),
                      ),
                      const SizedBox(width: 56),
                    ],
                  ),

                  const SizedBox(height: 50),

                  // 📏 LINHA DIVISÓRIA
                  const Divider(thickness: 1, indent: 1, endIndent: 1),
                  const SizedBox(height: 60),

                  // 📞 RODAPÉ — APOIO AO CLIENTE
                  const Text(
                    "APOIO AO CLIENTE",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFE8A848),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Linha de Atendimento 24H",
                    style: TextStyle(fontSize: 11, color: Colors.black87),
                  ),
                  const SizedBox(height: 19),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.phone,
                          size: 11, color: Color.fromARGB(255, 232, 168, 72)),
                      const SizedBox(width: 11),
                      Text("(+244) 222 641 840 | 923 168 840",
                          style: TextStyle(
                              fontSize: 11, color: Color(0xFFE8A848))),
                    ],
                  ),
                  const SizedBox(height: 0.8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.email,
                          size: 11, color: Color(0xFFE8A848)),
                      const SizedBox(width: 8),
                      Text("suporte.mcxpress@emis.co.ao",
                          style: TextStyle(
                              fontSize: 11, color: Color(0xFFE8A848))),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.info_outline, size: 11),
                      const SizedBox(width: 8),
                      Text("Precisa de ajuda?",
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 2),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ BOTÃO NÚMERO — QUADRADO COM BORDA CINZA
  Widget _botaoTeclado(String digito) {
    return Container(
      width: 38,
      height: 42,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFC4C4C4), width: 1.5),
        borderRadius: BorderRadius.circular(4),
        color: Colors.white,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _adicionarDigito(digito),
          borderRadius: BorderRadius.circular(4),
          child: Center(
            child: Text(
              digito,
              style: const TextStyle(
                fontSize: 26,
                color: Color(0xFF666666),
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  // ✅ BOTÃO DEL — EMBAIXO DO 7, MESMO ESTILO
  Widget _botaoTecladoDel() {
    return Container(
        width: 38,
        height: 42,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFC4C4C4), width: 1.5),
          borderRadius: BorderRadius.circular(4),
          color: Colors.white,
        ),
        child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _apagarUltimo,
              borderRadius: BorderRadius.circular(4),
              child: Center(
                child: Text(
                  'DEL',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                    fontWeight: FontWeight.w400,
                    height: 1.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            )));
  }
}
