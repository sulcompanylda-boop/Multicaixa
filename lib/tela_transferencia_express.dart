import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'tela_confirmar_transferencia_express.dart';
import 'config.dart';
import 'package:google_fonts/google_fonts.dart';

class TelaTransferenciaExpress extends StatefulWidget {
  const TelaTransferenciaExpress({super.key});

  @override
  State<TelaTransferenciaExpress> createState() =>
      _TelaTransferenciaExpressState();
}

class _TelaTransferenciaExpressState extends State<TelaTransferenciaExpress> {
  // Controladores dos campos
  final TextEditingController _telefoneController = TextEditingController();
  final TextEditingController _valorController = TextEditingController();
  final TextEditingController _ordenanteController =
      TextEditingController(text: 'Catao Sol');
  final TextEditingController _mensagemController = TextEditingController();

  @override
  void dispose() {
    _telefoneController.dispose();
    _valorController.dispose();
    _ordenanteController.dispose();
    _mensagemController.dispose();
    super.dispose();
  }

  // Formata Valor: 5.000,00 (ponto milhar, vírgula decimal)
  void _formatarValor(String valor) {
    String limpo = valor.replaceAll(RegExp(r'[^\d]'), '');

    if (limpo.isEmpty) {
      _valorController.text = '';
      return;
    }

    // Garante 3 dígitos mínimos (para centavos)
    limpo = limpo.padLeft(3, '0');

    // Separa centavos (últimos 2 dígitos)
    int numero = int.parse(limpo);
    String numStr = numero.toString().padLeft(3, '0');

    // Separa inteiros e centavos (últimos 2 dígitos)
    String centavos = numStr.substring(numStr.length - 2);
    String inteiros = numStr.substring(0, numStr.length - 2);

    // Formata inteiros com pontos a cada 3 dígitos
    String resultado = '';
    for (int i = inteiros.length - 1; i >= 0; i--) {
      if ((inteiros.length - i - 1) % 3 == 0 && i != inteiros.length - 1) {
        resultado = '.$resultado';
      }
      resultado = inteiros[i] + resultado;
    }

    String formatado = '$resultado,$centavos';
    _valorController.text = formatado;
    _valorController.selection =
        TextSelection.fromPosition(TextPosition(offset: formatado.length));
  }

  void _avancarParaConfirmacao() {
    final String telefone = _telefoneController.text.trim();
    final String valor = _valorController.text.trim();
    final String ordenante = _ordenanteController.text.trim();
    final String mensagem = _mensagemController.text.trim();

    if (telefone.isEmpty || valor.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text('Por favor, preencha o número de telemóvel e o valor.')),
      );
      return;
    }

    // Mapa de dados recolhidos para passar à tela de confirmação
    final Map<String, dynamic> dadosTransferencia = {
      'destinatario': telefone,
      'montante': '$valor Kz',
      'ordenante': ordenante,
      'mensagem': mensagem,
    };

    // Navegação para a TelaConfirmarTransferenciaExpress passando os dados:

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            TelaConfirmarTransferenciaExpress(dados: dadosTransferencia),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // HEADER LARANJA
          Container(
            color: const Color.fromARGB(255, 249, 143, 30),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios,
                        color: Color.fromARGB(255, 10, 10, 10), size: 24),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Center(
                      child: Image.asset(
                        'assets/logo.topo.completo.png.png',
                        height: 40,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(width: 25),
                ],
              ),
            ),
          ),

          // CONTEÚDO
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TÍTULO
                  Center(
                    child: Text(
                      'TRANSFERÊNCIA EXPRESS',
                      style: GoogleFonts.inter(
                        color: const Color(0xFFFF9800),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),

                  // CARTÃO
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        ConfigApp.caminhoCartao,
                        width: double.infinity,
                        fit: BoxFit
                            .contain, // 👈 Ajusta-se perfeitamente sem cortes
                      ),
                    ),
                  ),

                  const SizedBox(height: 1),
                  Center(
                    child: Text(
                      ConfigApp.cartaoAtual.id,
                      style: GoogleFonts.montserrat(
                        fontSize: 16,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // LINHA CINZA
                  Divider(
                    color: Colors.grey[300],
                    thickness: 1,
                    height: 20,
                  ),

                  const SizedBox(height: 6),

                  // ================= CAMPO: NÚMERO DE TELEMÓVEL =================
                  const Text('Número de telemóvel',
                      style: TextStyle(
                          color: Color.fromARGB(255, 138, 138, 138),
                          fontSize: 14)),
                  const SizedBox(height: 2),
                  TextField(
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      NumberSpacesFormatter(),
                    ],
                    controller: _telefoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide.none),
                      suffixIcon: Container(
                        width: 28,
                        height: 18,
                        margin: const EdgeInsets.only(right: 1),
                        decoration: BoxDecoration(
                          color: Colors.grey[700],
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Icon(Icons.person,
                            color: Colors.white, size: 16),
                      ),
                      // 👈 ISTO É O SEGREDO: Remove a restrição de altura mínima do ícone
                      suffixIconConstraints: const BoxConstraints(
                        minWidth: 24,
                        minHeight: 24,
                      ),
                    ),
                  ),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: EdgeInsets.only(top: 4.0),
                      child: Text('+Favoritos',
                          style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ================= CAMPO: VALOR =================
                  const Text('Valor (máximo de 250.000 Kz por transferência)',
                      style: TextStyle(
                          color: Color.fromARGB(255, 138, 138, 138),
                          fontSize: 11)),
                  const SizedBox(height: 5),
                  TextField(
                    controller: _valorController,
                    onChanged: _formatarValor,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: BorderSide.none,
                      ),
                      suffixText: ' Kz',
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ================= CAMPO: NOME ORDENANTE =================
                  const Text('Nome Ordenante',
                      style: TextStyle(
                          color: Color.fromARGB(255, 138, 138, 138),
                          fontSize: 11)),
                  const SizedBox(height: 2),
                  TextField(
                    controller: _ordenanteController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                      isDense: true, // 👈 Tornado compacto
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4), // 👈 Altura fina ajustada para 8
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ================= CAMPO: MENSAGEM =================
                  const Text('Mensagem (opcional)',
                      style: TextStyle(
                          color: Color.fromARGB(255, 138, 138, 138),
                          fontSize: 14)),
                  const SizedBox(height: 5),
                  TextField(
                    controller: _mensagemController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey[200],
                      isDense: true, // 👈 Tornado compacto
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4), // 👈 Altura fina ajustada para 8
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5),
                          borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // ================= ADICIONAR FAVORITO =================
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(Icons.star_border, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text('Adicionar Favorito',
                          style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Icon(Icons.keyboard_arrow_down,
                          color: Colors.grey, size: 18),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ================= BOTÃO ENVIAR =================
          Padding(
            padding:
                const EdgeInsets.only(top: 10, left: 46, right: 46, bottom: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _avancarParaConfirmacao,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 220, 165, 83),
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Enviar',
                  style: TextStyle(
                    color: Color.fromARGB(255, 184, 28, 28),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class NumberSpacesFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text.replaceAll(' ', '');
    if (text.length > 9)
      text = text.substring(0, 9); // Limita a 9 dígitos ex: 927620278

    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      if ((i + 1) % 3 == 0 && i + 1 != text.length) {
        buffer.write(' '); // Adiciona espaço a cada 3 dígitos
      }
    }

    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
