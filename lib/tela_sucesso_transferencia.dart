import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:multicaixa/tela_cartoes_express.dart';
import 'config.dart';
import 'package:google_fonts/google_fonts.dart';
import 'comprovativo_service.dart';

class TelaSucessoTransferencia extends StatefulWidget {
  // ✅ DADOS QUE VÊM DA TELA DE CONFIRMAÇÃO
  final Map<String, dynamic> dadosTransferencia;

  const TelaSucessoTransferencia({
    super.key,
    required this.dadosTransferencia,
  });

  @override
  State<TelaSucessoTransferencia> createState() =>
      _TelaSucessoTransferenciaState();
}

class _TelaSucessoTransferenciaState extends State<TelaSucessoTransferencia> {
  bool _mostrarSaldo = false; // ✅ Olho — ver/ocultar saldo

  // ✅ Copiar IBAN para clipboard
  void _copiarParaAreaDeTransferencia(String texto) {
    Clipboard.setData(ClipboardData(text: texto));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('IBAN copiado!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dados = widget.dadosTransferencia;

    // ✅ NÃO PRECISAS DE ConfigApp AQUI! Tudo vem já pronto!

    final ibanDestino = dados['ibanDestino'] ?? dados['iban'] ?? '';
    final beneficiario = dados['beneficiario'] ?? dados['nome'] ?? '';
    final valor = dados['valor'] ?? '0,00 Kz';

    // ... resto do código ✅ Sempre atual!
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🟧 CABEÇALHO LARANJA + LOGO EXPRESS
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
                  const SizedBox(width: 5),
                  const Text('',
                      style: TextStyle(
                          fontSize: 28,
                          color: Color(0xFFB81C1C),
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            // 📄 INFO SUPERIOR — IBAN + DATA + CARTÃO
// INFO SUPERIOR - IBAN + DATA + CARTÃO
            // INFO SUPERIOR - IBAN + DATA + CARTÃO
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // IBAN à esquerda
                  // IBAN à esquerda com cores separadas
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'IBAN: ',
                          style: GoogleFonts.robotoFlex(
                            fontSize: 10,
                            color: Color.fromARGB(255, 232, 144, 43),
                          ),
                        ),
                        TextSpan(
                          text: ConfigApp.cartaoAtual.iban,
                          style: GoogleFonts.robotoFlex(
                            fontSize: 10,
                            color: Color.fromARGB(221, 61, 60, 60),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Data/Hora e Cartão à direita
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Data e Hora do momento da transação
                      Text(
                        '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')} ${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}:${DateTime.now().second.toString().padLeft(2, '0')}',
                        style: GoogleFonts.robotoFlex(
                          fontSize: 10,
                          color: Color.fromARGB(255, 121, 121, 121),
                        ),
                      ),
                      const SizedBox(height: 1),
                      // Cartão
                      Text(
                        ConfigApp.cartaoAtual.numeroCartao,
                        style: GoogleFonts.robotoFlex(
                          fontSize: 10,
                          color: const Color.fromARGB(255, 121, 121, 121),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ✅ TÍTULO PRINCIPAL
            Text(
              'TRANSFERÊNCIA IBAN REALIZADA\nCOM SUCESSO',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(
                    255, 232, 144, 43), // Laranja Multicaixa Express
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 20),

            // 💰 MONTANTE
            Text(
              valor,
              style: GoogleFonts.robotoFlex(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 1),
            const Text(
              'MONTANTE',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 16,
                color: Color.fromARGB(255, 247, 197, 137),
                fontWeight: FontWeight.w200,
              ),
            ),
            const SizedBox(height: 15),

            // 🏦 IBAN DESTINO — clicável para copiar
            GestureDetector(
              onTap: () => _copiarParaAreaDeTransferencia(ibanDestino),
              child: Column(
                children: [
                  Text(
                    ibanDestino,
                    style: GoogleFonts.robotoFlex(
                      fontWeight: FontWeight.w200, // Regular para os dados
                      letterSpacing: 0.8,
                      fontSize: 16,
                      color: Color.fromARGB(134, 84, 83, 83),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'IBAN',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 16,
                      color: Color.fromARGB(255, 247, 197, 137),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // 👤 TITULAR
            Text(
              beneficiario,
              textAlign: TextAlign.center,
              style: GoogleFonts.robotoFlex(
                fontWeight: FontWeight.w300, // Regular para os dados
                letterSpacing: 0.8,
                fontSize: 16,
                color: Color.fromARGB(134, 84, 83, 83),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'TITULAR',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 16,
                color: Color.fromARGB(255, 247, 197, 137),
              ),
            ),
            const SizedBox(height: 20),

            // 📊 TABELA DE CUSTOS
            const Divider(thickness: 1, height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 54),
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
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      Text(valor,
                          style: GoogleFonts.robotoFlex(
                              color: Color.fromARGB(255, 121, 121, 121),
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(thickness: 1, height: 1),
            const SizedBox(height: 30),

            // 👁️ SALDO ATUAL — COM BOTÃO VER/OCULTAR
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. Label fixo
                Text(
                  'SALDO ACTUAL ',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                // 2. Valor vindo da ConfigApp ou Asteriscos
                Text(
                  _mostrarSaldo ? ConfigApp.saldoFormatado : '*****',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 121, 121, 121),
                  ),
                ),

                const SizedBox(width: 10),

                // 3. Botão do Olho com a cor e tamanho idênticos à imagem
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _mostrarSaldo = !_mostrarSaldo;
                    });
                  },
                  child: Icon(
                    _mostrarSaldo ? Icons.visibility : Icons.visibility_off,
                    color: const Color.fromARGB(
                        255, 220, 165, 83), // Laranja oficial Express
                    size: 20,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 📤 BOTÕES — ENVIAR EMAIL + GUARDAR/PARTILHAR // Fechamento da Row do Saldo

            const SizedBox(
                height: 10), // Espaço vertical entre o saldo e os botões

            // BOTÕES – ENVIAR EMAIL + GUARDAR/PARTILHAR
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. BOTÃO ENVIAR EMAIL
                _botaoAcao(
                  icon: Icons.email_outlined,
                  label: 'Enviar\npor email',
                  onTap: () {
                    debugPrint("Botão Enviar Email clicado!");
                    ComprovativoService.partilharOuEnviar(
                      context,
                      widget.dadosTransferencia,
                    );
                  },
                ),

                const SizedBox(width: 15),

                // 2. BOTÃO GUARDAR E PARTILHAR
                _botaoAcao(
                  icon: Icons.share_outlined,
                  label: 'Guardar e\nPartilhar',
                  onTap: () async {
                    debugPrint("Botão Guardar e Partilhar clicado!");
                    await ComprovativoService.partilharOuEnviar(
                      context,
                      widget.dadosTransferencia,
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ✅ BOTÃO CONTINUAR
            SizedBox(
              width: 280,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const TelaCartoesExpress()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 220, 165, 83),
                  padding:
                      const EdgeInsets.symmetric(vertical: 4, horizontal: 46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Continuar',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 184, 28, 28),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // ✅ BOTÃO DE AÇÃO — CÍRCULO COM ÍCONE
  Widget _botaoAcao({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Círculo Laranja com o Ícone dentro
          Container(
            width: 60,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                  color: const Color.fromARGB(255, 254, 184, 80), width: 1.5),
            ),
            child: Icon(
              icon,
              color: const Color.fromARGB(255, 254, 184, 80),
              size: 12,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: Color.fromARGB(255, 254, 184, 80),
            ),
          ),
        ],
      ),
    );
  }
}
