import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class AssinaturaService {
  // ALTERADO: Agora recebe 'File' em vez de 'Uint8List'
  static Future<Uint8List?> assinarPDFComServidor(File arquivo) async {
    // Coloque aqui o IP do seu computador onde o Node.js está rodando
    final String urlApi = Platform.isAndroid
        ? 'http://192.168.1.31:3000/assinar-pdf'
        : 'http://localhost:3000/assinar-pdf';

    try {
      final uri = Uri.parse(urlApi);
      final request = http.MultipartRequest('POST', uri);

      // ALTERADO: Agora enviamos o arquivo do caminho físico (path)
      // Isso garante que o Multer no Node.js receba o arquivo corretamente
      request.files.add(
        await http.MultipartFile.fromPath('file', arquivo.path),
      );

      // Enviando a requisição com timeout de 20 segundos
      final response =
          await request.send().timeout(const Duration(seconds: 20));

      if (response.statusCode == 200) {
        // Lê os bytes do PDF assinado que o servidor devolveu
        final bytes = await response.stream.toBytes();
        return Uint8List.fromList(bytes);
      } else {
        debugPrint("Erro no servidor: Status ${response.statusCode}");
        return null;
      }
    } catch (e) {
      debugPrint("Erro detalhado na assinatura: $e");
      return null;
    }
  }
}
