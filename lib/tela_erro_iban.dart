import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:multicaixa/tela_cartoes_express.dart';

class TelaErroIban extends StatelessWidget {
  const TelaErroIban({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Cabeçalho Laranja com o Logótipo
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.only(top: 40, bottom: 15, left: 20, right: 50),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 249, 143, 30),
                  Color.fromARGB(255, 249, 143, 30)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                // Ajusta o caminho do asset conforme tens configurado no pubspec.yaml
                Image.asset(
                  'assets/logo.topo.completo.png.png',
                  height: 45,
                ),
              ],
            ),
          ),

          // Conteúdo Central e Inferior
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 30),
                  // Ícone de Aviso Triangular
                  const Icon(
                    Icons.warning_amber_rounded,
                    size: 90,
                    color: Color.fromARGB(255, 249, 143, 30),
                  ),
                  const SizedBox(height: 10),

                  // Texto AVISO
                  Text(
                    'AVISO',
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 243, 148, 47),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Mensagens de Erro
                  Text(
                    'IBAN incorrecto.',
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      color: const Color.fromARGB(255, 158, 158, 158),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '(049)',
                    style: TextStyle(
                      fontSize: 13,
                      color: const Color.fromARGB(255, 158, 158, 158),
                    ),
                  ),

                  const Spacer(),

                  // Link Voltar a tentar
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Voltar a tentar',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Color.fromARGB(255, 52, 87, 145),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Botão Continuar
                  SizedBox(
                    width: double.infinity,
                    height: 35,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF2994A),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const TelaCartoesExpress()),
                          (route) => false,
                        );
                      },
                      child: Text(
                        'Continuar',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 156, 80, 80),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
