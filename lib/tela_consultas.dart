import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tela_saldos.dart';
import 'tela_movimentos.dart';
import 'tela_iban.dart';
import 'config.dart';

class TelaConsultas extends StatelessWidget {
  const TelaConsultas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 249, 143, 30),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Image.asset(
          'assets/logo.topo.completo.png.png',
          height: 32,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          const SizedBox(height: 2),
          Text(
            'CONSULTAS',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFE58B23),
            ),
          ),
          const SizedBox(height: 2),

          // Cartão Atlântico
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                ConfigApp.caminhoCartao,
                width: double.infinity,
                height: 200,
                fit: BoxFit.contain,
              ),
            ),
          ),

          const SizedBox(height: 5),
          Center(
            child: Text(
              ConfigApp.cartaoAtual.id,
              style: GoogleFonts.montserrat(
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Divider(indent: 30, endIndent: 30, color: Colors.black12),
          const SizedBox(height: 20),

          // Opções: SALDOS, MOVIMENTOS, IBAN
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: _botaoOpcaoConsulta(
                    'assets/saldos.png.png',
                    'SALDOS',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TelaSaldos()),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _botaoOpcaoConsulta(
                    'assets/movimentos.png.png', // Substitua pelo ícone de MOVIMENTOS
                    'MOVIMENTOS',
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const TelaMovimentos()),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _botaoOpcaoConsulta(
                      'assets/iban.png.png', // Substitua pelo ícone de IBAN
                      'IBAN', () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TelaIban()),
                    );
                  }),
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _botaoOpcaoConsulta(
      String caminhoIcone, String titulo, VoidCallback onTap) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300, width: 1),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                caminhoIcone,
                width: 46,
                height: 46,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              Text(
                titulo,
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: const Color.fromARGB(255, 152, 151, 151),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
