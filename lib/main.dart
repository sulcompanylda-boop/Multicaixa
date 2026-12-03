import 'dart:ffi';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'tela_autorizacao_operacao.dart';

import 'tela_submenu_transferencia.dart';
import 'tela_autorizacao_pin.dart';
import 'tela_transferencia_entre_cartoes.dart';
import 'tela_transferencia_express.dart';
import 'tela_transferencia_iban.dart';
import 'tela_confirmacao_page.dart';
import 'tela_sucesso_transferencia.dart';
import 'tela_sucesso.dart';
import 'spinner_carregamento.dart'; // Importa a função mostrarSpinner

import 'config.dart';
import 'tela_cartoes_express.dart';
import 'notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init(); // Inicializa as notificações
  runApp(const DemoApp());
}

class Cores {
  static const laranjaMCX = Color.fromARGB(255, 249, 143, 30);
  static const vermelhoBPC = PdfColor.fromInt(0xFFC00000);
  static const azulBPC = PdfColor.fromInt(0xFF00529B);
  static const cinzaTexto = PdfColors.grey800;
  static const cinzaClaro = PdfColors.grey400;
  static const cinzaSeparador = PdfColors.grey300;
  static const begeRodape = PdfColor.fromInt(0xFFF0EFE8);
}

Widget cabecalhoAppBar(BuildContext context, String titulo) {
  return AppBar(
    backgroundColor:
        const Color.fromARGB(255, 249, 143, 30), // Laranja oficial MCX
    title: Row(
      children: [
        Image.asset(
          'assets/logo.topo.completo.png',
          height: 34,
          errorBuilder: (context, error, stackTrace) {
            return const Text('',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold));
          },
        ),
        const SizedBox(width: 10),
        Text(titulo, style: const TextStyle(color: Colors.white, fontSize: 18)),
      ],
    ),
    iconTheme: const IconThemeData(color: Colors.white),
  );
}

class DadosApp {
  static const String nomeOrdenante = "Cartao Bpc";
  static final formatoDataHora = DateFormat("yyyy-MM-dd HH:mm:ss");
  static final formatoNomeArquivo = DateFormat("ddMMyyyy_HHmmss");
}

String gerarReferencia7Digitos() {
  final rnd = Random();
  return List.generate(7, (_) => rnd.nextInt(10)).join();
}

String formatarValor(double v) {
  final int inteiro = v.truncate();
  final String decimais = v.toStringAsFixed(2).split('.')[1];
  final String numero = inteiro.toString();
  String parteMilhares = '';
  int contador = 0;
  for (int i = numero.length - 1; i >= 0; i--) {
    if (contador > 0 && contador % 3 == 0) {
      parteMilhares = '.$parteMilhares';
    }
    parteMilhares = numero[i] + parteMilhares;
    contador++;
  }
  return '$parteMilhares,$decimais Kz';
}

Widget imagemSegura(
  String caminho, {
  double largura = 40,
  double altura = 40,
  IconData iconeFallback = Icons.payment,
}) {
  return Image.asset(
    caminho,
    width: largura,
    height: altura,
    fit: BoxFit.contain,
    errorBuilder: (context, erro, stackTrace) {
      return Container(
        width: largura,
        height: altura,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 249, 143, 30),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color: const Color.fromARGB(255, 249, 143, 30), width: 1),
        ),
        child: Icon(iconeFallback,
            color: const Color.fromARGB(255, 249, 143, 30),
            size: largura * 0.7),
      );
    },
  );
}

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multicaixa Express',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.montserratTextTheme(
          ThemeData.light().textTheme,
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const TelaApresentacao(),
        '/tela_autorizacao_pin': (context) => const TelaAutorizacaoPin(),
        '/tela_confirmacao_page': (context) {
          final args = ModalRoute.of(context)?.settings.arguments
                  as Map<String, dynamic>? ??
              {};
          return TelaConfirmacaoPage(dados: args);
        },
        '/tela_submenu_transferencia': (context) => TelaSubmenuTransferencia(),
        '/tela_cartoes_express': (context) => const TelaCartoesExpress(),
        '/tela_sucesso_transferencia': (context) {
          final args = ModalRoute.of(context)?.settings.arguments
                  as Map<String, dynamic>? ??
              {};
          return TelaSucessoTransferencia(dadosTransferencia: args);
        },
        '/sucesso': (context) => const TelaSucesso(),
        '/tela_transferencia_entre_cartoes': (context) =>
            TelaTransferenciaEntreCartoes(),
        '/tela_transferencia_express': (context) => TelaTransferenciaExpress(),
        '/tela_transferencia_iban': (context) => const TelaTransferenciaIBAN(),
      },
    );
  }
}

class TelaApresentacao extends StatefulWidget {
  const TelaApresentacao({super.key});
  @override
  State<TelaApresentacao> createState() => _TelaApresentacaoState();
}

class _TelaApresentacaoState extends State<TelaApresentacao> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => TelaPinLogin()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 143, 30),
      body: Center(
          child: imagemSegura('assets/logo.topo.completo.png.png',
              largura: 310, altura: 180)),
    );
  }
}

// ✅ DECLARA A TELA — FALTAVA ISTO!
class TelaPinLogin extends StatefulWidget {
  const TelaPinLogin({super.key});

  @override
  State<TelaPinLogin> createState() => _TelaPinLoginState();
}

class _TelaPinLoginState extends State<TelaPinLogin> {
  String _pin = '';

  // ✅ Adicionar dígito + spinner + navegação automática aos 6
  Future<void> _adicionarDigito(String numero) async {
    if (_pin.length < 6) {
      setState(() => _pin += numero);
      if (_pin.length == 6) {
        await mostrarSpinner(context, segundos: 10);
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const TelaCartoesExpress()),
        );
      }
    }
  }

  // ✅ Apagar último
  void _apagarUltimo() {
    if (_pin.isNotEmpty) {
      setState(() => _pin = _pin.substring(0, _pin.length - 1));
    }
  }

  // ✅ Botão número — centralizado
  Widget _botaoNumero(String numero) {
    return Container(
      width: 36,
      height: 40,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFC4C4C4), width: 1.5),
        borderRadius: BorderRadius.circular(4),
        color: Colors.white,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _adicionarDigito(numero),
          borderRadius: BorderRadius.circular(4),
          child: Center(
            child: Text(
              numero,
              style: const TextStyle(
                fontSize: 20,
                color: Color(0xFF666666),
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  // ✅ BOTÃO DEL — HORIZONTAL + CENTRALIZADO
  Widget _botaoDel() {
    return Container(
      width: 36,
      height: 40,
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
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF888888),
                fontWeight: FontWeight.w600,
                height: 1.0,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

// ✅ Teclado — igual à imagem
  Widget _tecladoCompleto() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _botaoNumero('1'),
            const SizedBox(width: 10),
            _botaoNumero('2'),
            const SizedBox(width: 10),
            _botaoNumero('3'),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _botaoNumero('4'),
            const SizedBox(width: 10),
            _botaoNumero('5'),
            const SizedBox(width: 10),
            _botaoNumero('6'),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _botaoNumero('7'),
            const SizedBox(width: 10),
            _botaoNumero('8'),
            const SizedBox(width: 10),
            _botaoNumero('9'),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 36, // ✅ Mesma largura do botão → DEL alinha com 7
              child: _botaoDel(),
            ),
            const SizedBox(width: 10), // ✅ Espaço IGUAL entre botões
            SizedBox(
              width: 36, // ✅ Mesma largura do botão → 0 alinha com 8
              child: _botaoNumero('0'),
            ),
            const SizedBox(width: 46),
          ],
        ),
      ],
    );
  }

  // ✅ BUILD COMPLETO — espaço branco entre teclado e rodapé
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
                  height: 48,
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

          // 📋 Meio — teclado + espaço branco
          Expanded(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center, // ✅ Teclado no centro
              children: [
                // ● Pontos do PIN
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                      6,
                      (i) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            width: 10,
                            height: 20,
                            decoration: BoxDecoration(
                              color: i < _pin.length
                                  ? const Color.fromARGB(255, 37, 36, 36)
                                  : const Color(0xFFC8C8C8),
                              shape: BoxShape.circle,
                            ),
                          )),
                ),
                const SizedBox(height: 9),

                const Text('PIN do serviço MULTICAIXA',
                    style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 11,
                        color: Color.fromARGB(255, 82, 82, 82))),
                const SizedBox(height: 20),

                _tecladoCompleto(), // ✅ Teclado

                const SizedBox(
                    height:
                        105), // ✅ ESPAÇO BRANCO ENTRE TECLADO E RODAPÉ — AQUI!
              ],
            ),
          ),

          // 📞 Rodapé — fixo em baixo
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            decoration: const BoxDecoration(
              border:
                  Border(top: BorderSide(color: Color(0xFFCCCCCC), width: 0.5)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('APOIO AO CLIENTE',
                    style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFFE69500),
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text(
                  'Linha de Atendimento 24H',
                  style: TextStyle(fontSize: 11, color: Colors.black87),
                ),
                const SizedBox(height: 19),
                Text('(+244) 222 641 840 | 923 168 840',
                    style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFFE69500),
                        decoration: TextDecoration.underline)),
                const SizedBox(height: 4),
                Text('suporte.mcxpress@emis.co.ao',
                    style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFFE69500),
                        decoration: TextDecoration.underline)),
                const SizedBox(height: 16),
                const Text('ⓘ Precisa de ajuda?',
                    style: TextStyle(fontSize: 11, color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget cabecalhoApp() {
  return Container(
    width: double.infinity,
    color: const Color.fromARGB(255, 249, 143, 30), // ✅ Mantém a cor
    // ✅ Sem MediaQuery — usamos valores fixos e seguros!
    padding: const EdgeInsets.symmetric(
      vertical: 9, // 🔹 Antes 6 → AGORA 4 (mais pequeno!)
      horizontal: 10,
    ),
    child: Center(
      child: imagemSegura(
        ConfigApp.caminhoLogoTopo,
        // ✅ Logo mais pequeno!
        largura: 20, // 🔹 Antes 57 → AGORA 40
        altura: 10, // 🔹 Antes 42 → AGORA 30
      ),
    ),
  );
}

Widget cartaoBPC() {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Image.asset(
            ConfigApp.caminhoCartao,
            width: double.infinity,
            fit: BoxFit.contain,
            errorBuilder: (context, _, __) => Container(
              height: 200,
              color: Colors.grey.shade200,
              alignment: Alignment.center,
              child: const Text("Cartão BPC",
                  style: TextStyle(
                      fontSize: 18, color: Color.fromARGB(255, 249, 143, 30))),
            ),
          ),
          Positioned(
              bottom: 35,
              right: 25,
              child: Text(ConfigApp.validadeCartao,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold))),
        ],
      ),
    ),
  );
}
