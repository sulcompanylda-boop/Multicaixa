import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config.dart'; // Importa a variável saldoFormatado

class TelaSaldos extends StatefulWidget {
  const TelaSaldos({super.key});

  @override
  State<TelaSaldos> createState() => _TelaSaldosState();
}

class _TelaSaldosState extends State<TelaSaldos> {
  @override
  Widget build(BuildContext context) {
    // Pega o saldo atualizado dinamicamente do config.dart
    final String valorExibido = ConfigApp.saldoFormatado;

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
        child: Column(
          children: [
            const SizedBox(height: 2),
            Text(
              'SALDOS',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 246, 159, 53),
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 2),

            // Cartão
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  ConfigApp.caminhoCartao,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit
                      .contain, // Ajusta a imagem para caber dentro do contêiner
                ),
              ),
            ),

            const SizedBox(height: 10),
            Text(
              ConfigApp.cartaoAtual.id,
              style: GoogleFonts.montserrat(
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 1),
            const Divider(indent: 20, endIndent: 30, color: Colors.black12),
            const SizedBox(height: 14),

            // Tabela de Saldos Dinâmica
            SizedBox(
              height: 85,
              width: 280,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.grey.shade400, width: 1),
                ),
                child: Column(
                  children: [
                    // Saldo no Topo
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 16),
                      alignment: Alignment.center,
                      child: Text(
                        valorExibido,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: Color.fromARGB(255, 246, 159, 53),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    Divider(height: 0, color: Colors.grey.shade400),
                    // Linha com Autorizado e Contabilístico
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 0),
                            decoration: BoxDecoration(
                              border: Border(
                                right: BorderSide(
                                    color: Colors.grey.shade400, width: 1),
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  valorExibido,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w300,
                                    color:
                                        const Color.fromARGB(255, 246, 159, 53),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Autorizado',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w300,
                                    color: const Color.fromARGB(255, 8, 8, 8),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            child: Column(
                              children: [
                                Text(
                                  valorExibido,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w300,
                                    color: Color.fromARGB(255, 246, 159, 53),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Contabilístico',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w300,
                                    color:
                                        const Color.fromARGB(255, 21, 21, 21),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
