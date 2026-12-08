import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tela_autorizacao_pin.dart';
import 'tela_autorizacao_pin_express.dart';

class TelaAutorizacaoOperacao extends StatefulWidget {
  const TelaAutorizacaoOperacao({super.key});

  @override
  State<TelaAutorizacaoOperacao> createState() =>
      _TelaAutorizacaoOperacaoState();
}

class _TelaAutorizacaoOperacaoState extends State<TelaAutorizacaoOperacao> {
  final TextEditingController _codigoController = TextEditingController();
  Timer? _timer;
  int _segundosRestantes = 59;
  bool _podeReenviar = false;

  @override
  void initState() {
    super.initState();
    _iniciarContador(atualizarUi: false);
    _gerarCodigoAutomatico();
  }

  // Gera um código aleatório de 8 caracteres (letras minúsculas e números) após 5 segundos
  Future<void> _gerarCodigoAutomatico() async {
    await Future.delayed(const Duration(seconds: 6));
    if (!mounted) return;

    const letras = 'abcdefghijklmnopqrstuvwxyz1234567890';
    final random = Random();
    final String codigoGerado = List.generate(
      8,
      (_) => letras[random.nextInt(letras.length)],
    ).join();

    setState(() {
      _codigoController.text = codigoGerado;
    });
  }

  void _iniciarContador({bool atualizarUi = true}) {
    _segundosRestantes = 59;
    _podeReenviar = false;

    if (atualizarUi && mounted) {
      setState(() {});
    }

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_segundosRestantes > 0) {
        setState(() {
          _segundosRestantes--;
        });
      } else {
        setState(() {
          _podeReenviar = true;
        });
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codigoController.dispose();
    super.dispose();
  }

  String _formatarTempo(int segundos) {
    final String ss = segundos.toString().padLeft(2, '0');
    return '00:00:$ss';
  }

  void _solicitarNovoCodigo() {
    if (_podeReenviar) {
      _codigoController.clear();
      _iniciarContador();
      _gerarCodigoAutomatico();
    }
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> dadosTransacao =
        (ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?) ??
            {};

    return Scaffold(
      backgroundColor: Colors.white,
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
            Text(
              'AUTORIZAÇÃO DA OPERAÇÃO',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 222, 166, 96),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'TOQUE NO CÓDIGO QUE APARECE NO TOPO DO TECLADO',
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: const Color.fromARGB(255, 132, 131, 131),
              ),
            ),
            const SizedBox(height: 30),

            // Campo do Código
            TextField(
              controller: _codigoController,
              readOnly: true,
              autofocus: true,
              keyboardType: TextInputType.text,
              autofillHints: const [AutofillHints.oneTimeCode],
              onChanged: (_) => setState(() {}),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[a-z0-9]')),
                _BloquearDigitacaoManualFormatter(),
              ],
              textAlign: TextAlign.center,
              maxLength: 8,
              style: const TextStyle(
                fontSize: 16,
                letterSpacing: 4,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                isDense: true,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
                counterText: '',
                filled: true,
                fillColor: const Color.fromARGB(255, 233, 232, 232),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Temporizador regressivo dinâmico e Reenvio
            GestureDetector(
              onTap: _podeReenviar ? _solicitarNovoCodigo : null,
              child: Text(
                _podeReenviar
                    ? 'Pedir novo código de verificação'
                    : 'Pedir novo código de verificação (${_formatarTempo(_segundosRestantes)})',
                style: GoogleFonts.montserrat(
                  fontSize: 12,
                  color: _podeReenviar
                      ? const Color.fromARGB(255, 220, 165, 83)
                      : Colors.grey.shade500,
                  fontWeight:
                      _podeReenviar ? FontWeight.bold : FontWeight.normal,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Botão Continuar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 220, 165, 83),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  if (_codigoController.text.trim().length != 8) {
                    return;
                  }

                  final isExpress =
                      dadosTransacao.containsKey('destinatario') ||
                          dadosTransacao['tipo'] == 'EXPRESS';

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => isExpress
                          ? const TelaAutorizacaoPinExpress()
                          : const TelaAutorizacaoPin(),
                      settings: RouteSettings(arguments: dadosTransacao),
                    ),
                  );
                },
                child: const Text(
                  'Continuar',
                  style: TextStyle(
                    color: Color.fromARGB(255, 184, 28, 28),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BloquearDigitacaoManualFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final int diferencaTamanho = newValue.text.length - oldValue.text.length;

    if (diferencaTamanho == 1) {
      return oldValue;
    }

    return newValue;
  }
}
