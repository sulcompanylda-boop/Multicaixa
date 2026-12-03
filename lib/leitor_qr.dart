import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'payment_parser.dart'; // Ajuste para o caminho real do seu arquivo

class TelaLeitorQR extends StatefulWidget {
  const TelaLeitorQR({super.key});

  @override
  State<TelaLeitorQR> createState() => _TelaLeitorQRState();
}

class _TelaLeitorQRState extends State<TelaLeitorQR> {
  final MobileScannerController _controlador = MobileScannerController();
  bool _codigoLido = false;

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9F29),
        title: Row(
          children: [
            Image.asset("assets/logo.topo.completo.png.png", height: 35),
          ],
        ),
        elevation: 0,
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: _controlador,
            onDetect: (capture) {
              if (_codigoLido) return;
              for (final codigo in capture.barcodes) {
                if (codigo.rawValue != null) {
                  _codigoLido = true;
                  _processarDadosQR(codigo.rawValue!);
                  return;
                }
              }
            },
          ),
          CustomPaint(
            painter: _MolduraLeitor(),
            child: const SizedBox.expand(),
          ),
          const Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Text(
              "Aproxime o código QR",
              style: TextStyle(color: Colors.white, fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  void _processarDadosQR(String textoQR) {
    try {
      // 1. Usa o parser oficial do ficheiro payment_parser.dart
      PaymentDetails detalhes = PaymentParser.parseCPMXV(textoQR);

      // 2. Navega passando os dados extraídos pelo parser
      Navigator.pushReplacementNamed(
        context,
        '/dadosCompra',
        arguments: {
          'valorCompra': detalhes.value.toStringAsFixed(2),
          'nomeEstabelecimento': "EMIS MULTICAIXA",
          'nif': "000000000",
          'localidade': "Luanda",
          'tpaId': detalhes.terminalId,
          'dataHora': "2026-09-21 18:11",
          'transacaoId': detalhes.checksum,
          'banco': "Multicaixa",
          'cartaoMascarado': "**** **** **** 1234",
        },
      );
    } catch (e) {
      debugPrint("Erro ao processar QR: $e");
      setState(() {
        _codigoLido = false; // Permite tentar ler novamente se falhar
      });
    }
  }
}

class _MolduraLeitor extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final largura = size.width * 0.75;
    final altura = size.width * 0.6;
    final esquerda = (size.width - largura) / 2;
    final topo = (size.height - altura) / 2;
    final retangulo = Rect.fromLTWH(esquerda, topo, largura, altura);

    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height)),
        Path()
          ..addRRect(
              RRect.fromRectAndRadius(retangulo, const Radius.circular(16))),
      ),
      Paint()..color = Colors.black54,
    );

    final canto = Paint()
      ..color = const Color(0xFFFF9F29)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    final tam = 30.0;

    canvas.drawLine(
        Offset(esquerda, topo), Offset(esquerda + tam, topo), canto);
    canvas.drawLine(
        Offset(esquerda, topo), Offset(esquerda, topo + tam), canto);
    canvas.drawLine(Offset(size.width - esquerda, topo),
        Offset(size.width - esquerda - tam, topo), canto);
    canvas.drawLine(Offset(size.width - esquerda, topo),
        Offset(size.width - esquerda, topo + tam), canto);
    canvas.drawLine(Offset(esquerda, topo + altura),
        Offset(esquerda + tam, topo + altura), canto);
    canvas.drawLine(Offset(esquerda, topo + altura),
        Offset(esquerda, topo + altura - tam), canto);
    canvas.drawLine(Offset(size.width - esquerda, topo + altura),
        Offset(size.width - esquerda - tam, topo + altura), canto);
    canvas.drawLine(Offset(size.width - esquerda, topo + altura),
        Offset(size.width - esquerda, topo + altura - tam), canto);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
