import 'package:flutter/material.dart';

class TelaSucesso extends StatelessWidget {
  const TelaSucesso({super.key});

  @override
  Widget build(BuildContext context) {
    // Recupera o argumento enviado pela tela anterior (se houver)
    final Map<String, dynamic>? argumentos =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final String valor = argumentos?['valor'] ?? '1.050,00';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9F29),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo.topo.completo.png.png',
              height: 32,
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const Icon(
              Icons.check_rounded,
              size: 90,
              color: Color(0xFFFF9F29),
            ),
            const SizedBox(height: 20),
            const Text(
              "SUCESSO",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF9F29),
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Compra efectuada\ncom sucesso.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 36),

            // Valor dinâmico vindo da compra
            Text(
              "$valor Kz",
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF9F29),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/', // Rota inicial do dashboard
                    (route) => false,
                  );
                },
                child: const Text(
                  "Continuar",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
