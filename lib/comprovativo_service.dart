import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';

class ComprovativoService {
  // Função auxiliar isolada para remover acentos e caracteres especiais
  static String _removerAcentos(String input) {
    const comAcentos =
        'ÀÁÂÃÄÅÇÈÉÊËÌÍÎÏÑÒÓÔÕÖÙÚÛÜÝÞßàáâãäåçèéêëìíîïñòóôõöùúûüýþÿ';
    const semAcentos =
        'AAAAAACEEEEIIIINOOOOOUUUUYThsaaaaaaceeeeiiiinooooouuuuythy';

    String resultado = input;
    for (int i = 0; i < comAcentos.length; i++) {
      resultado = resultado.replaceAll(comAcentos[i], semAcentos[i]);
    }
    return resultado;
  }

  static pw.Document _criarDocumentoComMetadados({DateTime? dataEmissao}) {
    const String padding =
        'EMIS_MULTICAIXA_EXPRESS_VALIDATION_TOKEN_HASH_SECURE_TRANSACTION_LOG_DATA_PADDING_BUFFER_BYTES_';
    final fontHelvetica = pw.Font.helvetica();
    final fontHelveticaBold = pw.Font.helveticaBold();
    final fontZapf = pw.Font.zapfDingbats();

    final doc = pw.Document(
      theme: pw.ThemeData.withFont(
        base: fontHelvetica,
        bold: fontHelveticaBold,
        icons: fontZapf,
      ),
      title: 'Comprovativo_Transferencia.pdf',
      author: 'Multicaixa Express Backend v4.2',
      producer: 'iText® 5.5.13.3 ©2000-2022 iText Group NV (AGPL-version)',
      creator: 'Multicaixa Express Backend v4.2',
      keywords:
          'EMIS, Multicaixa Express, Transação Bancária, Comprovativo Digital, ${padding * 40}',
      compress: true,
    );
    return doc;
  }

  static Future<pw.Document> gerarPDF({
    required Map<String, dynamic> dados,
    required DateTime
        dataOperacao, // Data fixa em que a transação ocorreu (ex: 18:21:31)
    required String numTransacao,
  }) async {
    // Logo após a linha 40, podes definir:
    final DateTime dataEmissaoPDF = DateTime.now();
// A operação aconteceu 20 segundos antes da emissão do documento:
    final DateTime dataOperacaoAjustada =
        dataEmissaoPDF.subtract(const Duration(seconds: 20));
    final pdf = _criarDocumentoComMetadados(dataEmissao: dataEmissaoPDF);
    // ... lógica de metadados e imagens ...

    // 2. Na Assinatura Digital (canto superior esquerdo)
    final String horaAssinaturaStr =
        '${dataEmissaoPDF.year}.${dataEmissaoPDF.month.toString().padLeft(2, '0')}.${dataEmissaoPDF.day.toString().padLeft(2, '0')} ${dataEmissaoPDF.hour.toString().padLeft(2, '0')}:${dataEmissaoPDF.minute.toString().padLeft(2, '0')}:${dataEmissaoPDF.second.toString().padLeft(2, '0')}';

    // Asset do Logo BPC
    final logoBytes = await rootBundle.load('assets/logo.bpc.png.png');
    final imagemLogoBpc = pw.MemoryImage(logoBytes.buffer.asUint8List());

    // Dados dinâmicos
    final String dataHoraFormatada =
        '${dataOperacaoAjustada.day.toString().padLeft(2, '0')}-${dataOperacaoAjustada.month.toString().padLeft(2, '0')}-${dataOperacaoAjustada.year} ${dataOperacaoAjustada.hour.toString().padLeft(2, '0')}:${dataOperacaoAjustada.minute.toString().padLeft(2, '0')}:${dataOperacaoAjustada.second.toString().padLeft(2, '0')}';

    // Destinatário limpo de acentos e caracteres especiais indesejados
    final String destinatario = _removerAcentos(
      (dados['beneficiario'] ?? dados['destinatario'] ?? dados['nome'] ?? '-')
          .toString()
          .toUpperCase(),
    );

    final String iban =
        (dados['iban'] ?? dados['ibanDestino'] ?? '-').toString();

    // Tratamento limpo para evitar duplicação do "Kz"
    String rawValor = (dados['valor'] ?? dados['montante'] ?? '0,00')
        .toString()
        .replaceAll(' Kz', '')
        .replaceAll('Kz', '')
        .trim();

    final String montanteFormatado = '$rawValor Kz';
    final String comissao =
        _removerAcentos((dados['comissao'] ?? '-').toString());
    final String imposto =
        _removerAcentos((dados['imposto'] ?? '-').toString());
    final String totalFormatado = '$rawValor Kz';

    // Cores fiéis
    final corCaixaApoio = PdfColor.fromHex('#D9D6C5');

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero, // Permite posicionamento absoluto exato
        build: (pw.Context context) {
          return pw.Stack(
            children: [
              pw.Positioned(
                left: 37,
                top: 86,
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'Digitally signed by',
                      style: const pw.TextStyle(
                          fontSize: 6, color: PdfColors.black),
                    ),
                    pw.Text(
                      'noreply@mcxexpress.co.ao',
                      style: const pw.TextStyle(
                          fontSize: 6, color: PdfColors.black),
                    ),
                    pw.Text(
                      'Data: $horaAssinaturaStr WAT',
                      style: const pw.TextStyle(
                          fontSize: 6, color: PdfColors.black),
                    ),
                  ],
                ),
              ),

              // 2. Logo BPC (Left: 467, Top: 83, Width: 90)
              pw.Positioned(
                left: 467,
                top: 57,
                child: pw.Image(imagemLogoBpc, width: 90),
              ),

              // 3. Título Central "Comprovativo Digital"
              pw.Positioned(
                left: 0,
                right: 0,
                top: 118,
                child: pw.Center(
                  child: pw.Text(
                    'Comprovativo Digital',
                    style: pw.TextStyle(
                        font: pw.Font.helvetica(),
                        fontSize: 14.5,
                        color: PdfColor.fromHex('#A61C1C')),
                  ),
                ),
              ),

              // Linha divisória horizontal sob o título
              pw.Positioned(
                left: 35,
                right: 35,
                top: 140,
                child: pw.Divider(thickness: 2.5, color: PdfColors.grey300),
              ),

              // 4. Subtítulo
              pw.Positioned(
                left: 0,
                right: 0,
                top: 172,
                child: pw.Center(
                  child: pw.Text(
                    'Detalhe da operação realizada através do canal MULTICAIXA Express.',
                    style:
                        pw.TextStyle(font: pw.Font.helvetica(), fontSize: 11),
                  ),
                ),
              ),

              // 5. RÓTULOS FIXOS À ESQUERDA DA BARRA (FontSize: 11)
              _buildLabelFixa('Data - Hora', 243),
              _buildLabelFixa('Operação', 267),
              _buildLabelFixa('Destinatário', 289),
              _buildLabelFixa('IBAN', 311),
              _buildLabelFixa('Montante', 334),
              _buildLabelFixa('Comissão', 355),
              _buildLabelFixa('Imposto', 377),
              _buildLabelFixa('Total', 398),
              _buildLabelFixa('Transacção', 422),

              // 6. BARRA VERTICAL VERMELHA / VINHO (Entre rótulos e valores)
              pw.Positioned(
                left: 213,
                top: 243,
                child: pw.Container(
                    width: 1.8,
                    height: 195,
                    color: PdfColor.fromHex('#A61C1C')),
              ),
              pw.Positioned(
                top: 0,
                left: 0,
                child: pw.Text(
                  '4', // Um espaço em branco ou caractere
                  style: pw.TextStyle(
                    font: pw.Font.zapfDingbats(),
                    fontSize: 1,
                    color: PdfColors.white,
                  ),
                ),
              ),

              // 7. VALORES DINÂMICOS COM POSICIONAMENTO EXATO (Left: 225, FontSize: 11)
              _buildValorDinamico(dataHoraFormatada, 243),
              _buildValorDinamico('Transferência Bancária', 267),
              _buildValorDinamico(destinatario, 289),
              _buildValorDinamico(iban, 311),
              _buildValorDinamico(montanteFormatado, 334),
              _buildValorDinamico(comissao, 355),
              _buildValorDinamico(imposto, 377),
              _buildValorDinamico(totalFormatado, 398),
              _buildValorDinamico(numTransacao, 422),

              // 8. SLOGAN E BPC - MCX EMV (RODAPÉ)
              pw.Positioned(
                left: 0,
                right: 0,
                bottom: 240,
                child: pw.Center(
                  child: pw.Column(
                    children: [
                      pw.Text('Cuidar do presente, assegurar o futuro.',
                          style: const pw.TextStyle(
                              fontSize: 12, color: PdfColors.black)),
                      pw.SizedBox(height: 2),
                      pw.Text('BPC - MCX EMV',
                          style: const pw.TextStyle(
                              fontSize: 13, color: PdfColors.black)),
                    ],
                  ),
                ),
              ),

              // 9. CAIXA CINZA / BEGE INFERIOR (RODAPÉ)
              pw.Positioned(
                left: 35,
                right: 35,
                bottom: 160,
                child: pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.symmetric(
                      vertical: 10, horizontal: 10),
                  color: corCaixaApoio,
                  child: pw.Column(
                    children: [
                      pw.Text(
                        'Caso necessite de obter alguma informação, contacte por favor a nossa linha de apoio MULTICAIXA (24h):',
                        style: const pw.TextStyle(fontSize: 8),
                      ),
                      pw.SizedBox(height: 5),
                      pw.Text(
                        '(+244) 222 641 840 | 923 168 840',
                        style: const pw.TextStyle(fontSize: 8),
                      ),
                      pw.SizedBox(height: 1),
                      pw.Center(
                        child: pw.SizedBox(
                          width: 390,
                          child: pw.Divider(
                            thickness: 0.5,
                            height: 16,
                            color: PdfColors.grey700,
                          ),
                        ),
                      ),
                      pw.SizedBox(height: 3),
                      pw.Text(
                        'IBAN: 001001120215219801167 | 500294******8302',
                        style: const pw.TextStyle(fontSize: 8),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf;
  }

  // Helper para rótulo fixo alinhado à direita antes da barra
  static pw.Widget _buildLabelFixa(String texto, double top) {
    return pw.Positioned(
      right: 395, // Alinhado perfeitamente antes da barra no Left 215
      top: top,
      child: pw.Text(
        texto,
        style: pw.TextStyle(
          font: pw.Font.helveticaBold(),
          fontSize: 11,
        ),
      ),
    );
  }

  // Helper para valor dinâmico alinhado em Left: 225
  static pw.Widget _buildValorDinamico(String texto, double top) {
    return pw.Positioned(
      left: 227,
      top: top,
      child: pw.Text(
        texto,
        style: pw.TextStyle(
          font: pw.Font.helvetica(),
          fontSize: 11,
        ),
      ),
    );
  }

  // Gerador de 11 dígitos aleatórios para o nome do ficheiro
  static String _gerar11DigitosAleatorios() {
    final random = Random();
    String resultado = '';
    for (int i = 0; i < 11; i++) {
      resultado += random.nextInt(10).toString();
    }
    return resultado;
  }

  static String _gerarIdTransacaoRastreavel() {
    final int tempo = DateTime.now().millisecondsSinceEpoch;
    String parteTempo = tempo.toString().substring(tempo.toString().length - 6);

    final random = Random();
    String parteRandom = (random.nextInt(100)).toString().padLeft(2, '0');

    return '$parteTempo$parteRandom';
  }

  static Future<void> partilharOuEnviar(
    BuildContext context,
    Map<String, dynamic> dados,
  ) async {
    final agora = DateTime.now();
    final numTransacao = _gerarIdTransacaoRastreavel();

    final pdfDoc = await gerarPDF(
        dados: dados, dataOperacao: agora, numTransacao: numTransacao);
    final bytes = await pdfDoc.save();

    final String ano = agora.year.toString();
    final String mes = agora.month.toString().padLeft(2, '0');
    final String dia = agora.day.toString().padLeft(2, '0');
    final String hora = agora.hour.toString().padLeft(2, '0');
    final String minuto = agora.minute.toString().padLeft(2, '0');
    final String segundo = agora.second.toString().padLeft(2, '0');
    final String digitos11 = _gerar11DigitosAleatorios();

    final String nomeFicheiro =
        'comprovativo_$ano$mes${dia}_$hora$minuto${segundo}_$digitos11.pdf';

    final output = await getTemporaryDirectory();
    final file = File('${output.path}/$nomeFicheiro');
    await file.writeAsBytes(bytes);

    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'Comprovativo de Transferência',
    );
  }
}
