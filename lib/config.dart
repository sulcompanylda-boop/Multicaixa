import 'package:flutter/material.dart';

class MovimentosModel {
  final String data;
  final String descricao;
  final String montante;

  MovimentosModel({
    required this.data,
    required this.descricao,
    required this.montante,
  });
}

class CartaoModel {
  final String id;
  final String numeroCartao; // Ex: "Cartão 1", "Cartão 2"
  double saldoDisponivel;
  double saldoContabilistico;
  double saldoAutorizado;
  String iban;
  List<MovimentosModel> listaMovimentos;

  CartaoModel({
    required this.id,
    required this.numeroCartao,
    required this.saldoDisponivel,
    required this.saldoContabilistico,
    required this.saldoAutorizado,
    required this.iban,
    required this.listaMovimentos,
  });
}

class TransacaoModel {
  final String dataHora;
  final String
      tipo; // Ex: 'Transferência', 'Compra', 'Levantamento', 'Transf. Express'
  final String montante;
  final String custo;
  final String total;
  final String estado;
  final String transaccaoId;
  final String cartaoUsado;

  // Campos específicos de IBAN (opcionais)
  final String? ibanDestino;
  final String? nomeDestino;

  // Campos específicos de Express (opcionais)
  final String? destinatario;
  final String? mensagem;

  TransacaoModel({
    required this.dataHora,
    required this.tipo,
    required this.montante,
    required this.custo,
    required this.total,
    required this.estado,
    required this.transaccaoId,
    required this.cartaoUsado,
    this.ibanDestino,
    this.nomeDestino,
    this.destinatario,
    this.mensagem,
  });
}

class HistoricoTransacoes {
  // Lista dinâmica onde entram todas as operações reais do app
  static List<TransacaoModel> lista = [
    TransacaoModel(
      dataHora: '2026-09-13 18:17',
      tipo: 'Transferência',
      montante: '330.000,00',
      custo: 'Isento',
      total: '330.000,00',
      estado: 'Sucesso',
      transaccaoId: '85511006',
      ibanDestino: 'AO06.0005.0000.5921.3942.0612.3',
      nomeDestino: 'CAMILO PACIENCIA CORREIA MOTA',
      cartaoUsado: '5002 94******578 8',
    ),
    TransacaoModel(
      dataHora: '2026-09-07 04:54',
      tipo: 'Transferência',
      montante: '50,00',
      custo: 'Isento',
      total: '50,00',
      estado: 'Sucesso',
      transaccaoId: '4411547',
      ibanDestino: 'AO06.0040.0000.3236.1797.1016.1',
      nomeDestino: 'RAFAEL DO NASCIMENTO SANGOYA',
      cartaoUsado: '5002 94******578 8',
    ),
    TransacaoModel(
      dataHora: '2026-09-06 19:03',
      tipo: 'Compra',
      montante: '1.250,00',
      custo: '0,00',
      total: '1.250,00',
      estado: 'Sucesso',
      transaccaoId: '4411502',
      ibanDestino: 'N/A',
      nomeDestino: 'Supermercado Jumbo',
      cartaoUsado: '5002 94******578 8',
    ),
    TransacaoModel(
      dataHora: '2026-09-06 19:03',
      tipo: 'Compra',
      montante: '260.250,00',
      custo: '0,00',
      total: '260.250,00',
      estado: 'Sucesso',
      transaccaoId: '4411502',
      ibanDestino: 'N/A',
      nomeDestino: 'SIMILAK LDA',
      cartaoUsado: '5002 94******578 8',
    ),
  ];

  static void adicionarTransacao(TransacaoModel nova) {
    lista.insert(0, nova);
  }
}

class ConfigApp {
  // Índice do cartão selecionado (0 = BPC, 1 = Sol, 2 = Atlântico)
  static int cartaoSelecionadoIndex = 0;

  // GETTER OBRIGATÓRIO:
  static CartaoModel get cartaoAtual => meusCartoes[cartaoSelecionadoIndex];

  // Lista com os 3 cartões e os respetivos dados independentes
  static List<CartaoModel> meusCartoes = [
    // 1. Cartão BPC
    CartaoModel(
      id: 'Cartão EMPRESA',
      numeroCartao: '500294******5788',
      saldoDisponivel: 96456000.45,
      saldoContabilistico: 96456000.45,
      saldoAutorizado: 96456000.45,
      iban: 'AO06.0010.0112.0215.2198.0116.7',
      listaMovimentos: [
        MovimentosModel(
          data: "02-12-2026",
          descricao: "TRF HBMB p/ ***",
          montante: "-2.600.000,00",
        ),
        MovimentosModel(
          data: "17-09-2026",
          descricao: "ATM-TRF para 00**",
          montante: "-3.080.000,00",
        ),
        MovimentosModel(
          data: "13-09-2026",
          descricao: "TRF HBMB p/ ***",
          montante: "-330.000,00",
        ),
        MovimentosModel(
          data: "07-08-2026",
          descricao: "DESP Lenvatamen**",
          montante: "-1.520,00",
        ),
        MovimentosModel(
          data: "06-08-2026",
          descricao: "IVA s/ Comissao**",
          montante: "-210,80",
        ),
        MovimentosModel(
          data: "06-08-2026",
          descricao: "TPA-MCX500294**",
          montante: "-811.400,00",
        ),
        MovimentosModel(
          data: "05-08-2026",
          descricao: "TPA-EMV5002*5",
          montante: "-119.400,00",
        ),
        MovimentosModel(
          data: "05-08-2026",
          descricao: "ATM-TRF para 00**",
          montante: "-920.000,00",
        ),
        MovimentosModel(
          data: "05-08-2026",
          descricao: "ATM-TRF para 00**",
          montante: "-2.510.000,00",
        ),
        MovimentosModel(
          data: "04-07-2026",
          descricao: "TPA-MCX500294**",
          montante: "-899.400,00",
        ),
        MovimentosModel(
          data: "04-07-2026",
          descricao: "TPA-MCX500294**",
          montante: "-150.000,00",
        ),
        MovimentosModel(
          data: "05-08-2026",
          descricao: "TPA-EMV5002*5",
          montante: "-769.000,00",
        ),
        MovimentosModel(
          data: "03-07-2026",
          descricao: "TRF HBMB p/ ***",
          montante: "-10.000,00",
        ),
        MovimentosModel(
          data: "05-08-2026",
          descricao: "ATM-TRF para 00**",
          montante: "-790.150,00",
        ),
        MovimentosModel(
          data: "05-08-2026",
          descricao: "ATM-TRF para 00**",
          montante: "-90.000,00",
        ),
      ],
    ),

    // 2. Cartão Banco Sol
    CartaoModel(
      id: 'Cartão despesas ',
      numeroCartao: '500294******1122',
      saldoDisponivel: 191000.00,
      saldoContabilistico: 191000.00,
      saldoAutorizado: 191000.00,
      iban: 'AO06.0044.0000.7830.6655.1013.6',
      listaMovimentos: [],
    ),

    // 3. Cartão Atlântico
    CartaoModel(
      id: 'Cartão compras casa',
      numeroCartao: '500294******3344',
      saldoDisponivel: 8580000.40,
      saldoContabilistico: 8580000.40,
      saldoAutorizado: 8580000.40,
      iban: 'AO06.0055.0000.3138.2426.1014.8',
      listaMovimentos: [],
    ),
  ];

  // Variáveis gerais do aplicativo
  static String caminhoLogoTopo = "assets/logo.topo.completo.png";
  static String caminhoCartao = "assets/cartao.bpc.png";
  static String caminhoLogoBpc = "assets/logo.bpc.png";
  static const String validadeCartao = "";
  static const String emailAssinatura = "noreply@mcxexpress.co.ao";
  static const String apoioTelefone = "+244 222 641 840 | 923 168 840";
  static const String fraseInstitucional =
      "Cuidar do presente, assegurar o futuro.\nBPC - MCX EMV";
  static const String custoOperacao = "Isento";

  static String get saldoFormatado {
    List<String> partes =
        ConfigApp.cartaoAtual.saldoDisponivel.toStringAsFixed(2).split('.');
    String inteiros = partes[0];
    RegExp reg = RegExp(r'(\d+)(\d{3})');

    while (reg.hasMatch(inteiros)) {
      inteiros = inteiros.replaceAllMapped(
          reg, (Match match) => '${match[1]}.${match[2]}');
    }

    String decimais = partes[1];
    return "$inteiros,$decimais Kz";
  }

  // Função estática para debitar o saldo do cartão ativo
  static void debitarSaldo(double valor) {
    if (ConfigApp.cartaoAtual.saldoDisponivel >= valor) {
      ConfigApp.cartaoAtual.saldoDisponivel -= valor;
    }
  }

  // Função para construir o layout do topo
  static Widget buildInfoSuperior() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IBAN à esquerda
          Text(
            'IBAN: ${ConfigApp.cartaoAtual.iban}',
            style: const TextStyle(
              fontSize: 10,
              color: Colors.black87,
            ),
          ),
          // Data/Hora e Cartão à direita
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                DateTime.now().toString().substring(0, 19),
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                ConfigApp.cartaoAtual.numeroCartao,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
