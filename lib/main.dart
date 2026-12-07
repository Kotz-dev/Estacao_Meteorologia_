import 'package:flutter/material.dart';

import 'tela_lista.dart';

void main() => runApp(const EstacaoApp());

class EstacaoApp extends StatelessWidget {
  const EstacaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Estação Meteorológica',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: const TelaLista(),
    );
  }
}
