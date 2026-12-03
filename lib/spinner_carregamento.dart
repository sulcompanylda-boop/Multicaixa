import 'package:flutter/material.dart';

Future<void> mostrarSpinner(
  BuildContext context, {
  int segundos = 10,
  double tamanho =
      55.0, // Ajusta este valor para mudar o tamanho (padrão é 36.0)
}) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: const Color.fromRGBO(0, 0, 0, 0.88),
    useRootNavigator: true,
    builder: (_) => PopScope(
      canPop: false,
      child: Center(
        child: SizedBox(
          width: tamanho,
          height: tamanho,
          child: const CircularProgressIndicator(
            color: Color.fromARGB(255, 249, 143, 30),
            strokeWidth:
                5, // Espessura do traço (aumenta ou diminui conforme o tamanho)
          ),
        ),
      ),
    ),
  );

  await Future.delayed(Duration(seconds: segundos));

  if (context.mounted) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}
