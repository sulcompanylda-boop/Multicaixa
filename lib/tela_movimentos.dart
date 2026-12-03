import 'package:flutter/material.dart';
import 'config.dart';
import 'package:google_fonts/google_fonts.dart';

class TelaMovimentos extends StatelessWidget {
  const TelaMovimentos({super.key});

  @override
  Widget build(BuildContext context) {
    // 🎛️ AJUSTES MANUAIS (Altere aqui para mudar o aspeto visual)
    final double tamanhoFonte = 11.0;
    final double paddingLinha = 6.0;
    final double larguraColunaData = 85.0;
    final double larguraColunaMontante = 90.0;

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
          'assets/logo.topo.completo.png.png', // Substitua pelo caminho da sua logo express
          height: 34,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            Text(
              'MOVIMENTOS',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFE58B23),
              ),
            ),
            const SizedBox(height: 10),
            // Imagem do Cartão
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
            const SizedBox(height: 3),

            // Nome do Cartão
            const SizedBox(height: 1),
            Center(
              child: Text(
                ConfigApp.cartaoAtual.id,
                style: GoogleFonts.montserrat(
                  fontSize: 14,
                  color: Colors.grey.shade400,
                ),
              ),
            ),
            Center(
              child: SizedBox(
                width: 285,
                child: Divider(
                  thickness: 0.5,
                  height: 14,
                  color: const Color.fromARGB(255, 158, 158, 158),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Caixa de Saldos
            Center(
              child: SizedBox(
                height: 85,
                width: 265,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 18),
                        child: Text(
                          ConfigApp.saldoFormatado,
                          style: TextStyle(
                              color: Color.fromARGB(255, 246, 159, 53),
                              letterSpacing: 0.5,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                      ),
                      const Divider(
                          height: 2, thickness: 1, color: Colors.grey),
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Column(
                                children: [
                                  Text(ConfigApp.saldoFormatado,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color:
                                              Color.fromARGB(255, 246, 159, 53),
                                          letterSpacing: 0.5,
                                          fontWeight: FontWeight.w400)),
                                  const Text("Autorizado",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 17, 17, 17),
                                          fontSize: 10)),
                                ],
                              ),
                            ),
                          ),
                          Container(
                              height: 45,
                              width: 1,
                              color: Colors.grey.shade400),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Column(
                                children: [
                                  Text(ConfigApp.saldoFormatado,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color:
                                              Color.fromARGB(255, 246, 159, 53),
                                          letterSpacing: 0.5,
                                          fontWeight: FontWeight.w400)),
                                  const Text("Contabilístico",
                                      style: TextStyle(
                                          color:
                                              Color.fromARGB(255, 17, 17, 17),
                                          fontSize: 10)),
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
            ),
            const SizedBox(height: 8),
            // Cabeçalho da Tabela
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
              child: Row(
                children: [
                  SizedBox(
                    width: larguraColunaData,
                    child: Text("Data",
                        style: TextStyle(
                            fontSize: tamanhoFonte,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400)),
                  ),
                  Expanded(
                    child: Text("Descrição",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: tamanhoFonte,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400)),
                  ),
                  SizedBox(
                    width: larguraColunaMontante,
                    child: Text("Montante (Kz)",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontSize: tamanhoFonte,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 0),
            Center(
              child: SizedBox(
                width: 300,
                child: Divider(
                  thickness: 1,
                  height: 16,
                  color: const Color.fromARGB(255, 158, 158, 158),
                ),
              ),
            ),

            // Lista de Movimentos com Ajustes Manuais
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: ConfigApp.cartaoAtual.listaMovimentos.length,
              separatorBuilder: (context, index) => const Divider(
                  height: 1,
                  thickness: 0.5,
                  color: Color.fromARGB(255, 187, 186, 186)),
              itemBuilder: (context, index) {
                final item = ConfigApp.cartaoAtual.listaMovimentos[index];
                return Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: paddingLinha, horizontal: 12),
                  child: Row(
                    children: [
                      SizedBox(
                        width: larguraColunaData,
                        child: Text(item.data,
                            style: TextStyle(
                                fontSize: tamanhoFonte,
                                color:
                                    const Color.fromARGB(255, 145, 145, 145))),
                      ),
                      Expanded(
                        child: Text(item.descricao,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: tamanhoFonte,
                                color:
                                    const Color.fromARGB(255, 145, 145, 145)),
                            overflow: TextOverflow.ellipsis),
                      ),
                      SizedBox(
                        width: larguraColunaMontante,
                        child: Text(
                          item.montante
                              .replaceAll(' Kz ', '')
                              .replaceAll(' Kz ', '')
                              .trim(),
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              fontSize: tamanhoFonte,
                              color: const Color.fromARGB(255, 188, 97, 97),
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
