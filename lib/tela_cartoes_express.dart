import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tela_pagamentos.dart';
import 'tela_transferencia_express.dart';
import 'tela_submenu_transferencia.dart';
import 'tela_consultas.dart';
import 'tela_pagamentosQR.dart';
import 'tela_actividade.dart';
import 'config.dart';

class TelaCartoesExpress extends StatefulWidget {
  const TelaCartoesExpress({super.key});
  @override
  State<TelaCartoesExpress> createState() => _TelaCartoesExpressState();
}

class _TelaCartoesExpressState extends State<TelaCartoesExpress> {
  final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>(); // 👈 1. Adicionado aqui
  final PageController _pageController = PageController();
  int _paginaAtual = 0;

  // Lista com os caminhos dos assets dos teus cartões
  final List<String> _cartoesAssets = [
    'assets/cartao.bpc.png.png', // Caminho para a imagem do cartão BPC
    'assets/cartao.sol.png.jpeg',
    'assets/cartao.atlantico.jpeg', // Caminho para a imagem do cartão Atlântico
  ];

  @override
  Widget build(BuildContext context) {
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
                const EdgeInsets.only(top: 14, bottom: 1, left: 8, right: 8),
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
                      width: 200,
                      height: 32,
                      child: Center(
                        child: Image.asset(
                          'assets/logo.topo.completo.png.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 18), // Mantém o centro equilibrado
              ],
            ),
          ),

          // O teu conteúdo restante continua aqui...
          const SizedBox(height: 1),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text("CARTÕES",
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        color: Color.fromARGB(255, 237, 158, 74),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      )),

                  // CARROSEL DE CARTÕES COM ASSETS (Tamanho Real e sem cortes)
                  SizedBox(
                    height: 180,
                    // Altura ajustada para acomodar o cartão inteiro
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: ConfigApp.meusCartoes.length,
                      onPageChanged: (int index) {
                        setState(() {
                          _paginaAtual = index;
                          ConfigApp.cartaoSelecionadoIndex = index;
                          ConfigApp.caminhoCartao = _cartoesAssets[
                              index]; // 👈 Atualiza a imagem global
                        });
                      },
                      itemBuilder: (context, index) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 1, vertical: 4),
                            child: Image.asset(
                              _cartoesAssets[index],
                              fit: BoxFit.contain,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // TÍTULO DO CARTÃO (Ex: Cartão 1, Cartão 2)
                  Text(
                    'Cartão ${_paginaAtual + 1}',
                    style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 1),

                  // INDICADORES DE PONTOS DINÂMICOS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_cartoesAssets.length, (index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _paginaAtual == index
                              ? Colors.black54
                              : Colors.grey.shade300,
                        ),
                      );
                    }),
                  ),
                  // MOSTRA OS ÍCONES APENAS SE ESTIVER NO CARTÃO 2 (_paginaAtual == 1)
                  _paginaAtual == 1
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icone_compras.png.jpeg',
                              height: 27,
                            ),
                            const SizedBox(width: 4),
                            Image.asset(
                              'assets/transferencias_express.png.jpg',
                              height: 27,
                            ),
                          ],
                        )
                      : const SizedBox
                          .shrink(), // Se não for o cartão 2, não ocupa espaço nenhum!
                  // GRID DE OPÇÕES / SERVIÇOS DO APLICATIVO
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 0, left: 2, right: 2, bottom: 26),
                    child: GridView.count(
                      crossAxisCount: 3,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.90,
                      children: [
                        botaoOpcao("assets/icones/carregamentos.png.jpg",
                            "CARREGAMENTOS", () {}),
                        botaoOpcao(
                          "assets/icones/transferencias_express.png.jpg",
                          "TRANSFERÊNCIAS\nEXPRESS",
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => TelaTransferenciaExpress(),
                              ),
                            );
                          },
                          desabilitado: _paginaAtual == 0 ||
                              _paginaAtual ==
                                  2, // Desabilita no BPC (0) e Atlântico (2)
                        ),
                        botaoOpcao(
                            "assets/icones/levantamentos_sem_cartao.png.jpg",
                            "LEVANTAMENTOS\nSEM CARTÃO",
                            () {}),
                        botaoOpcao(
                            "assets/icones/pagamentos.png.jpg", "PAGAMENTOS",
                            () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => TelaPagamentos()));
                        }),
                        botaoOpcao("assets/icones/transferencias.png.jpg",
                            "TRANSFERÊNCIAS", () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      TelaSubmenuTransferencia()));
                        }),
                        botaoOpcao("assets/icones/compras.png.jpg", "COMPRAS",
                            () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => TelaPagamentosQR()));
                        }),
                        botaoOpcao(
                          "assets/icones/consultas.png.jpg",
                          "CONSULTAS",
                          () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const TelaConsultas()),
                            );
                          },
                        ),
                        botaoOpcao(
                            "assets/icones/operacoes_por_autorizar.png.jpg",
                            "OPERAÇÕES POR\nAUTORIZAR",
                            () {}),
                        botaoOpcao("assets/icones/debitos_diretos.png.jpg",
                            "DÉBITOS\nDIRETOS", () {}),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget botaoOpcao(String caminhoIcone, String titulo, VoidCallback onTap,
      {bool desabilitado = false}) {
    return Opacity(
      opacity: desabilitado
          ? 0.35
          : 1.0, // Fica meio transparente quando desabilitado
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: desabilitado
              ? null
              : onTap, // Desativa o toque se estiver desabilitado
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade300, width: 1),
            ),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  caminhoIcone,
                  width: 100,
                  height: 50,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 5),
                Text(
                  titulo,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: const Color.fromARGB(255, 143, 140, 140),
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
