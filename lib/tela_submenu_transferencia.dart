import 'package:flutter/material.dart';
import 'tela_transferencia_iban.dart';
import 'tela_transferencia_express.dart';
import 'tela_transferencia_entre_cartoes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'config.dart';

class TelaSubmenuTransferencia extends StatelessWidget {
  const TelaSubmenuTransferencia({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 249, 143, 30),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: Color.fromARGB(255, 24, 23, 23)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo.topo.completo.png.png',
              height: 40,
              errorBuilder: (_, __, ___) => const SizedBox(),
            ),
            const SizedBox(width: 8),
            const Text(
              '',
              style: TextStyle(
                  color: Color.fromARGB(255, 249, 143, 30),
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 5), // Espaço entre AppBar e Título
            Text(
              'TRANSFERÊNCIAS',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 237, 158, 74),
              ),
              textAlign: TextAlign.center, // ✅ Corrigido!
            ),
            SizedBox(height: 1),
            // Cartão Dinâmico
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  ConfigApp.caminhoCartao,
                  width: double.infinity,
                  height: 170,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            Text(
              ConfigApp.cartaoAtual.id,
              style: TextStyle(
                  color: Color.fromARGB(137, 172, 170, 170), fontSize: 16),
            ),
            Divider(
              color: Colors.grey[300],
              thickness: 0.5,
              height: 20,
            ),
            const SizedBox(height: 6),

            // Botões do submenu
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.90,
                children: [
                  _botaoSubmenu(
                    iconPath: 'assets/transferencias_iban.png.jpg',
                    label: 'TRANSFERÊNCIAS\nIBAN',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const TelaTransferenciaIBAN()),
                      );
                    },
                  ),
                  _botaoSubmenu(
                    iconPath: 'assets/transferencias_express.png.jpg',
                    label: 'TRANSFERÊNCIAS\nEXPRESS',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const TelaTransferenciaExpress()),
                      );
                    },
                  ),
                  _botaoSubmenu(
                    iconPath: 'assets/transferencia_entre_cartoes.png.jpeg',
                    label: 'TRANSFERÊNCIA\nENTRE CARTÕES',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                const TelaTransferenciaEntreCartoes()),
                      );
                    },
                  ),
                  _botaoSubmenu(
                    iconPath: 'assets/favoritos.png.jpeg',
                    label: 'FAVORITOS',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Abrir Favoritos')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _botaoSubmenu({
    required String iconPath,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // ✅ Evita overflow!
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Ícone
            Image.asset(
              iconPath,
              height: 56, // ✅ Tamanho fixo do ícone
              width: 56,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 0.90),
            // Texto
            Text(
              label,
              style: const TextStyle(
                fontSize: 9,
                color: Color.fromARGB(221, 123, 121, 121),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2, // ✅ Permite 2 linhas sem quebrar
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
