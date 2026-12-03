import 'package:flutter/material.dart';

class TelaTransferenciaEntreCartoes extends StatelessWidget {
  const TelaTransferenciaEntreCartoes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transferência entre cartoes'),
        backgroundColor: Colors.orange,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text(
          'Tela de Transferência entre cartoes',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
