import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl =
      "https://multicaixa-git-main-sul-company.vercel.app";

  static Future<void> testarLigacao() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        print("Ligação bem-sucedida: ${response.body}");
      } else {
        print("Erro no servidor: ${response.statusCode}");
      }
    } catch (e) {
      print("Erro de ligação: $e");
    }
  }

  static Future<String?> buscarTitularPorIban(String iban) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/api/ibans'));
      if (response.statusCode == 200) {
        final List<dynamic> lista = jsonDecode(response.body);
        final ibanAlvo =
            iban.replaceAll('.', '').replaceAll(' ', '').toUpperCase();

        for (final item in lista) {
          if (item is Map<String, dynamic>) {
            final ibanDb = (item['iban'] ?? '')
                .toString()
                .replaceAll('.', '')
                .replaceAll(' ', '')
                .toUpperCase();
            if (ibanDb == ibanAlvo) {
              return item['titular']?.toString();
            }
          }
        }
      }
    } catch (e) {
      print("Erro ao buscar IBAN: $e");
    }
    return null;
  }
}
