import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config.dart'; // Importa o teu ficheiro de dados
import 'tela_detalhe_transacao.dart'; // Ecrã de detalhes que vamos criar a seguir
import 'tela_cartoes_express.dart';

class TelaActividade extends StatefulWidget {
  const TelaActividade({super.key});
  @override
  State<TelaActividade> createState() => _TelaActividadeState();
}

class _TelaActividadeState extends State<TelaActividade> {
  final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>(); // 👈 1. Adicionado aqui

  @override
  Widget build(BuildContext context) {
    final int totalTransacoes = HistoricoTransacoes.lista.length;
    return Scaffold(
      key: _scaffoldKey, // 👈 2. Atribuído aqui
      backgroundColor: Colors.white,
      drawer: Drawer(
        width: MediaQuery.of(context).size.width *
            0.62, // Ocupa aprox. metade do visor como pedido
        backgroundColor: Colors.white,
        elevation: 0,
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            children: [
              // 1. Início (Ícone de seta apontando para cima/direita em linha fina)
              ListTile(
                dense: true,
                visualDensity:
                    const VisualDensity(vertical: -1, horizontal: -4),
                minLeadingWidth: 24, // Reduz o espaço à esquerda do ícone
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 4.0,
                leading: const Icon(Icons.navigation_outlined,
                    color: Color.fromARGB(255, 158, 157, 157), size: 13),
                title: const Text(
                  'Início',
                  style: TextStyle(
                      color: Color(0xFFE58B23),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context); // Fecha o menu
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const TelaCartoesExpress()),
                  );
                },
              ),

              // 2. Gestão de Cartões (Ícone de cartões sobrepostos em linha fina)
              ListTile(
                dense: true,
                visualDensity:
                    const VisualDensity(vertical: -1, horizontal: -4),
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 4.0,
                leading: const Icon(Icons.credit_card_outlined,
                    color: Color.fromARGB(255, 158, 157, 157), size: 13),
                title: const Text(
                  'Gestão de Cartões',
                  style: TextStyle(
                      color: Color(0xFFE58B23),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
                onTap: () => Navigator.pop(context),
              ),
              // 3. Actividade (Ícone de relógio/calendário com detalhe de pasta)
              ListTile(
                dense: true,
                visualDensity:
                    const VisualDensity(vertical: -1, horizontal: -4),
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 4.0,
                leading: const Icon(Icons.account_balance_wallet_outlined,
                    color: Color.fromARGB(255, 158, 157, 157), size: 13),
                title: const Text(
                  'Actividade',
                  style: TextStyle(
                      color: Color(0xFFE58B23),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context); // Fecha o menu
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const TelaActividade()),
                  );
                },
              ),

              // 4. Configurações (Ícone de engrenagem fina)
              ListTile(
                dense: true,
                visualDensity:
                    const VisualDensity(vertical: -1, horizontal: -4),
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 4.0,
                leading: const Icon(Icons.settings_outlined,
                    color: Color.fromARGB(255, 158, 157, 157), size: 13),
                title: const Text(
                  'Configurações',
                  style: TextStyle(
                      color: Color(0xFFE58B23),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
                onTap: () => Navigator.pop(context),
              ),

              // 5. Apoio ao Cliente (Ícone de auscultadores/suporte)
              ListTile(
                dense: true,
                visualDensity:
                    const VisualDensity(vertical: -1, horizontal: -4),
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 4.0,
                leading: const Icon(Icons.headset_mic_outlined,
                    color: Color.fromARGB(255, 158, 157, 157), size: 13),
                title: const Text(
                  'Apoio ao Cliente',
                  style: TextStyle(
                      color: Color(0xFFE58B23),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
                onTap: () => Navigator.pop(context),
              ),

              // 6. Sobre MCX Express (Ícone de engrenagem com estrela/ponto central)
              ListTile(
                dense: true,
                visualDensity:
                    const VisualDensity(vertical: -1, horizontal: -4),
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 4.0,
                leading: const Icon(Icons.ac_unit_outlined,
                    color: Color.fromARGB(255, 158, 157, 157), size: 13),
                title: const Text(
                  'Sobre MCX Express',
                  style: TextStyle(
                      color: Color(0xFFE58B23),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
                onTap: () => Navigator.pop(context),
              ),

              // 7. Privacidade e Termos (Ícone de escudo com visto/traço)
              ListTile(
                dense: true,
                visualDensity:
                    const VisualDensity(vertical: -1, horizontal: -4),
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 4.0,
                leading: const Icon(Icons.admin_panel_settings_outlined,
                    color: Color.fromARGB(255, 158, 157, 157), size: 13),
                title: const Text(
                  'Privacidade e Termos',
                  style: TextStyle(
                      color: Color(0xFFE58B23),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
                onTap: () => Navigator.pop(context),
              ),

              // 8. Perguntas frequentes (Ícone de interrogação num círculo)
              ListTile(
                dense: true,
                visualDensity:
                    const VisualDensity(vertical: -1, horizontal: -4),
                contentPadding: EdgeInsets.zero,
                horizontalTitleGap: 4.0,
                leading: const Icon(Icons.help_outline_rounded,
                    color: Color.fromARGB(255, 158, 157, 157), size: 13),
                title: const Text(
                  'Perguntas frequentes',
                  style: TextStyle(
                      color: Color(0xFFE58B23),
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          // CABEÇALHO LARANJA COM BOTÃO DE MENU À ESQUERDA
          Container(
            width: double.infinity,
            color: const Color.fromARGB(255, 249, 143, 30),
            padding:
                const EdgeInsets.only(top: 24, bottom: 8, left: 8, right: 8),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.menu,
                      color: Color.fromARGB(255, 14, 13, 13)),
                  onPressed: () {
                    _scaffoldKey.currentState?.openDrawer(); // 👈 Abre o menu
                  },
                ),
                Expanded(
                  child: Center(
                    child: SizedBox(
                      width: 250,
                      height: 42,
                      child: Center(
                        child: Image.asset(
                          'assets/logo.topo.completo.png.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 28), // Mantém o centro equilibrado
              ],
            ),
          ),
          // TÍTULO E CONTADOR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 24), // Equilíbrio
                Text(
                  'ACTIVIDADE',
                  style: GoogleFonts.robotoFlex(
                    color: const Color.fromARGB(255, 237, 158, 74),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 249, 143, 30),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '$totalTransacoes',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE0E0E0)),

          // LISTA DE TRANSAÇÕES
          Expanded(
            child: ListView.builder(
              itemCount: HistoricoTransacoes.lista.length,
              itemBuilder: (context, index) {
                final item = HistoricoTransacoes.lista[index];
                return Column(
                  children: [
                    ListTile(
                      onTap: () {
                        // Clicar na operação abre os detalhes cirúrgicos
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                TelaDetalheTransacao(transacao: item),
                          ),
                        );
                      },
                      leading: Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromARGB(255, 249, 143, 30),
                              width: 1),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      title: Text(
                        '${item.dataHora}   ${item.tipo}',
                        style: const TextStyle(
                          color: Color.fromARGB(255, 167, 166, 166),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Divider(
                        height: 1, thickness: 1, color: Color(0xFFEFEFEF)),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
