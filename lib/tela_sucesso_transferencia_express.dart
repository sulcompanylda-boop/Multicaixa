import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config.dart'; // Contém AppConfig.saldoAtual ou similar
import 'comprovativo_express.dart'; // Contém ComprovativoService.enviarPorEmail e partilhar
import 'tela_cartoes_express.dart';

class TelaSucessoTransferenciaExpress extends StatefulWidget {
  final Map<String, dynamic> dadosTransferencia;

  const TelaSucessoTransferenciaExpress({
    super.key,
    required this.dadosTransferencia,
  });

  @override
  State<TelaSucessoTransferenciaExpress> createState() =>
      _TelaSucessoTransferenciaExpressState();
}

class _TelaSucessoTransferenciaExpressState
    extends State<TelaSucessoTransferenciaExpress> {
  bool _mostrarSaldo = false;

  @override
  Widget build(BuildContext context) {
    final dados = widget.dadosTransferencia; // 👈 Igual à linha 35 da imagem 4!

    final String destinatario = dados['destinatario'] ?? '---';
    final String ordenante = dados['ordenante'] ?? '---';
    final String mensagem = dados['mensagem'] ?? '---';
    final String valor = dados['montante'] ?? dados['valor'] ?? '0,00 Kz';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor:
            const Color.fromARGB(255, 249, 143, 30), // Laranja Express
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Image.asset(
          'assets/logo.topo.completo.png.png',
          height: 35,
          errorBuilder: (_, __, ___) => const Text(
            'EXPRESS',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              // Título de Sucesso
              Text(
                'TRANSFERÊNCIA EXPRESS\nREALIZADA COM SUCESSO',
                textAlign: TextAlign.center,
                style: GoogleFonts.robotoFlex(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 242, 165, 57),
                ),
              ),
              const SizedBox(height: 25),

              // MONTANTE
              Text(
                valor,
                style: GoogleFonts.robotoFlex(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'MONTANTE',
                style: TextStyle(
                    fontSize: 12, color: Color.fromARGB(255, 242, 165, 57)),
              ),
              const SizedBox(height: 20),

              // DESTINATÁRIO
              Text(
                destinatario,
                style: GoogleFonts.robotoFlex(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'DESTINATÁRIO',
                style: TextStyle(
                    fontSize: 12, color: Color.fromARGB(255, 242, 165, 57)),
              ),
              const SizedBox(height: 10),

              // ORDENANTE
              Text(
                ordenante,
                style: GoogleFonts.robotoFlex(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'ORDENANTE',
                style: TextStyle(
                    fontSize: 12, color: Color.fromARGB(255, 242, 165, 57)),
              ),
              const SizedBox(height: 20),

              // MENSAGEM
              Text(
                mensagem.isEmpty ? '---' : mensagem,
                style: GoogleFonts.robotoFlex(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'MENSAGEM',
                style: TextStyle(fontSize: 12, color: Color(0xFFD38B28)),
              ),
              const SizedBox(height: 10),

              const Divider(thickness: 0.5, color: Colors.black26),

              // TABELA CUSTO / ISENTO E TOTAL
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Custo',
                        style: TextStyle(color: Colors.black54, fontSize: 12)),
                    Text('Isento',
                        style: TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Text(
                    valor,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),

              const Divider(thickness: 0.5, color: Colors.black26),
              const SizedBox(height: 10),

              // SALDO ACTUAL COM BOTÃO DE OCULTAR/MOSTRAR
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 1. Label fixo
                  Text(
                    'SALDO ACTUAL ',
                    style: GoogleFonts.inter(
                      fontSize: 12,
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

              // BOTÕES ENVIAR POR EMAIL E PARTILHAR (ComprovativoService)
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
                      ComprovativoExpress.partilharOuEnviar(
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
                      await ComprovativoExpress.partilharOuEnviar(
                        context,
                        widget.dadosTransferencia,
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 30),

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
                        const EdgeInsets.symmetric(vertical: 2, horizontal: 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Continuar',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 184, 28, 28),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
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
