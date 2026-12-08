import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'tela_confirmacao_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tela_erro_iban.dart';
import 'config.dart';
import 'spinner_carregamento.dart';

class TelaTransferenciaIBAN extends StatefulWidget {
  const TelaTransferenciaIBAN({super.key});

  @override
  State<TelaTransferenciaIBAN> createState() => _TelaTransferenciaIBANState();
}

class _TelaTransferenciaIBANState extends State<TelaTransferenciaIBAN> {
  final TextEditingController _ctrlIbanNumeros = TextEditingController();
  final TextEditingController _ctrlValor = TextEditingController();
  bool _isFavoritoValor = false;

  // MAPA DE IBANS COM NOMES
  final Map<String, String> _registroIBAN = {
    'AO06004000003236179710161': 'RAFAEL DO NASCIMENTO SANGOYA',
    'AO06004000002527806110118': 'RUFINA MATILDE SERAFIM',
    'AO06000600008927784630149': 'ROSAF-MR-PRESTAÇÃO DE SERVIÇOS. LDA',
    'AO06004000006310062010120': 'SUZETHCLIANA QUINTAS',
    'AO06000600006633987230177': 'JULIA ELIANY VIEIRA BINGO BINGO',
    'AO06005800000801451810143': 'C GOLA COMERCIAL SU LDA',
    'AO06004000000035581410247': 'MABOQUE GESTAO EMPREENDIMENTOS',
    'AO06004000008916367610129': 'A G P FILHOS LDA',
    'AO06006600000001417001526': 'CHIK CHIK GESTAO HOTEIS LIMITADA',
    'AO06000600001729230730177': 'HOTEL PRESIDENTE S.A.R.L',
    'AO06006600000194393110169': 'DAVID ZAU',
    'AO06004700002876202610255': 'AGROSAPI COM PREST DE SERV IMP E EXP SU',
    'AO06004000002140807510376': 'AGROSAPI COMERCIO PREST SERV SU LDA',
    'AO06004700002856904910141': 'GRUPO IMACI-COMERCIO GERAL IMP E EXP LDA',
    'AO06004000002046781110075': 'GRUPO IMACI COMERCIO GERAL IMP E EXP LDA',
    'AO06004400002198312710185': 'SOCIEDADE SIX AND SEVEN LDA NOVO HOTEL',
    'AO06004000006515340510132': 'DEIRO JAMBA DA SILVEIRA',
    'AO06000600003923798130122': 'BRAÚLIO CÉSAR PINHO DE CARVALHO',
    'AO06006600000970940710186': 'MING CHIH CHEN',
    'AO06004400002586886610103': 'MING CHIH CHEN',
    'AO06005500009627956810139': 'MOAMED ABDALLAHI BAHA',
    'AO06004000005557077910160': 'CHIK CHIK GESTAO HOTEIS LDA'
  };

  String _nomeTitular = '';
  @override
  void dispose() {
    _ctrlIbanNumeros.dispose();
    _ctrlValor.dispose();
    super.dispose();
  }

  // Formata IBAN: apenas 21 números com pontos a cada 4
  void _formatarIban(String valor) {
    String limpo = valor.replaceAll(RegExp(r'[^\d]'), '');

    // Limita a 21 dígitos
    if (limpo.length > 21) {
      limpo = limpo.substring(0, 21);
    }

    // Formata com pontos a cada 4 dígitos
    String formatado = '';
    for (int i = 0; i < limpo.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formatado += '.';
      }
      formatado += limpo[i];
    }

    _ctrlIbanNumeros.text = formatado;
    _ctrlIbanNumeros.selection =
        TextSelection.fromPosition(TextPosition(offset: formatado.length));

    // BUSCA NOME DO TITULAR
    String ibanSemPontos = 'AO06$limpo'; // AO06 + 21 números

    print('DEBUG - IBAN digitado: $formatado');
    print('DEBUG - IBAN sem pontos: $ibanSemPontos');
    print('DEBUG - IBANs no mapa: ${_registroIBAN.keys.toList()}');

    setState(() {
      _nomeTitular = _registroIBAN[ibanSemPontos] ?? '';
      print('DEBUG - Nome encontrado: $_nomeTitular');
    });
  }

  // Formata Valor: 5.000,00 (ponto milhar, vírgula decimal)
  void _formatarValor(String valor) {
    String limpo = valor.replaceAll(RegExp(r'[^\d]'), '');

    if (limpo.isEmpty) {
      _ctrlValor.text = '';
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
    _ctrlValor.text = formatado;
    _ctrlValor.selection =
        TextSelection.fromPosition(TextPosition(offset: formatado.length));
  }

  Future<void> _enviar() async {
    if (_ctrlIbanNumeros.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha o IBAN')),
      );
      return;
    }

    if (_nomeTitular.isEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const TelaErroIban(),
        ),
      );
      return;
    }
    if (_ctrlValor.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preencha o Valor')),
      );
      return;
    }

    await mostrarSpinner(context, segundos: 7);

    if (!mounted) return;

    String ibanCompleto = 'AO06.${_ctrlIbanNumeros.text}';

// Substitui esta condição pela verificação real da tua base de dados (ex: se o nome do titular for vazio ou inválido)
    bool ibanValido = _nomeTitular.isNotEmpty;

    if (ibanValido) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TelaConfirmacaoPage(
            dados: {
              'ibanDestino': ibanCompleto,
              'beneficiario': _nomeTitular,
              'valor': '${_ctrlValor.text} Kz',
            },
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const TelaErroIban(),
        ),
      );
    }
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
                      'TRANSFERÊNCIA IBAN',
                      style: GoogleFonts.inter(
                        color: const Color.fromARGB(255, 237, 158, 74),
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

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
                        fontSize: 14,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // LINHA CINZA
                  Divider(
                    color: Colors.grey[300],
                    thickness: 0.5,
                    height: 20,
                  ),

                  const SizedBox(height: 2),

                  // CAMPO IBAN
                  Text(
                    'IBAN',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 150, 150, 150),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                    child: Row(
                      children: [
                        // O A006 fica sempre estático e visível, quer cliques ou não
                        Text(
                          'A006 ',
                          style: GoogleFonts.robotoFlex(
                            fontSize: 14,
                            color: const Color.fromARGB(255, 175, 175, 175),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _ctrlIbanNumeros,
                            onChanged: _formatarIban,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              isDense: true,
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              hintText: '',
                            ),
                            style: GoogleFonts.robotoFlex(
                              fontSize: 14,
                              color: const Color.fromARGB(255, 19, 18, 18),
                              fontWeight: FontWeight.w400,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp('[0-9]')),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // TITULAR (se encontrado)

                  if (_nomeTitular.isNotEmpty) ...[
                    const SizedBox(height: 5),
                    Text(
                      '',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color.fromARGB(255, 251, 249, 249),
                          ),
                    ),
                    const SizedBox(height: 0),
                    Visibility(
                      visible: false, // Deixa totalmente invisível
                      maintainSize:
                          false, // Mantém o espaço do texto na tela (mude para false se quiser recolher o espaço)
                      maintainAnimation: true,
                      maintainState: true,
                      child: Text(
                        _nomeTitular,
                        style: const TextStyle(
                          color: Color.fromARGB(255, 250, 249, 249),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 0),

                  // +FAVORITOS IBAN (direita)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Ação favorito
                        },
                        child: Text(
                          '+Favoritos',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 140, 139, 139),
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  // CAMPO VALOR
                  Text(
                    'Valor',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 124, 124, 124),
                    ),
                  ),
                  const SizedBox(height: 1),
                  TextField(
                      cursorColor: const Color.fromARGB(255, 109, 109,
                          109), // Cor da linha/cursor piscante // Espessura do cursor
                      style: GoogleFonts.robotoFlex(
                        fontSize: 16,
                        fontWeight: FontWeight
                            .w100, // Deixa os números digitados bem finos
                        color: const Color.fromARGB(
                            255, 109, 109, 109), // Cor dos números digitados
                        letterSpacing: 0.5,
                      ),
                      controller: _ctrlValor,
                      onChanged: _formatarValor,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.right,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                      ],
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 2,
                          horizontal: 5,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFEBEBEB),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: BorderSide.none,
                        ),
                        hintText: '',
                        suffixText: 'Kz',
                        suffixStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      )),

                  const SizedBox(height: 5),

                  // ADICIONAR AOS FAVORITOS (apenas botão)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isFavoritoValor = !_isFavoritoValor;
                          });
                        },
                        child: Row(
                          children: [
                            Icon(
                              _isFavoritoValor
                                  ? Icons.star
                                  : Icons.star_outline,
                              color: const Color.fromARGB(255, 241, 186, 104),
                              size: 12,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              'Adicionar Favorito',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 156, 155, 153),
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 1),
                ],
              ),
            ),
          ),

          // BOTÃO ENVIAR
          Padding(
            padding:
                const EdgeInsets.only(top: 10, left: 46, right: 46, bottom: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _enviar,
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
