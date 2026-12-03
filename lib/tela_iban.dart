import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config.dart'; // Importa a variável ibanApenas

class TelaIban extends StatelessWidget {
  const TelaIban({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabeçalho idêntico ao resto do app
          Container(
            color: const Color.fromARGB(255, 249, 143, 30),
            padding:
                const EdgeInsets.only(top: 26, bottom: 10, left: 10, right: 10),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back,
                      color: Color.fromARGB(255, 12, 12, 12)),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Center(
                    child: Image.asset(
                      'assets/logo.topo.completo.png.png', // 👈 O teu logo do topo nos assets
                      height: 38,
                      errorBuilder: (context, error, stackTrace) => Text(
                        '',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Título centralizado
          Center(
            child: Text(
              'CONSULTA DE IBAN',
              style: GoogleFonts.robotoFlex(
                color: const Color(0xFFE58B23),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Imagem do cartão vinda dos assets
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                ConfigApp.caminhoCartao,
                width: double.infinity,
                fit: BoxFit.contain, // 👈 Ajusta-se perfeitamente sem cortes
              ),
            ),
          ),
          const SizedBox(height: 5),

          // Nome do Cartão e Linha Divisória
          Center(
            child: Text(
              ConfigApp.cartaoAtual.id,
              style: GoogleFonts.montserrat(
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: SizedBox(
              width: 298,
              child: Divider(
                thickness: 0.8,
                color: const Color.fromARGB(255, 179, 178, 178),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Campo do IBAN puxado do ConfigApp
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'IBAN:',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  ConfigApp.cartaoAtual
                      .iban, // 👈 IBAN dinâmico obtido do config.dart
                  style: const TextStyle(
                    color: Color.fromARGB(255, 161, 160, 160),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),

          // Botão centralizado de Cópia para Clipboard
          Center(
            child: GestureDetector(
              onTap: () {
                Clipboard.setData(
                    ClipboardData(text: ConfigApp.cartaoAtual.iban));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('IBAN copiado para o clipboard!'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFD67C1C),
                        width: 0.5,
                      ),
                    ),
                    child: const Icon(
                      Icons.copy_rounded,
                      color: Color.fromARGB(255, 239, 152, 59),
                      size: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Copiar IBAN\npara clipboard',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color.fromARGB(255, 239, 152, 59),
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
