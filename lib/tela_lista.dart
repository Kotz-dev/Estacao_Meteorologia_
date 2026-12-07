import 'package:flutter/material.dart';

import 'registro.dart';
import 'tela_formulario.dart';

class TelaLista extends StatefulWidget {
  const TelaLista({super.key});

  @override
  State<TelaLista> createState() => _TelaListaState();
}

class _TelaListaState extends State<TelaLista> {
  // Lista em memória: os dados são perdidos ao fechar o aplicativo.
  final List<Registro> _registros = [];

  // Sem índice cadastra um novo registro; com índice edita o existente.
  Future<void> _abrirFormulario({int? indice}) async {
    final resultado = await Navigator.push<Registro>(
      context,
      MaterialPageRoute(
        builder: (_) => TelaFormulario(
          registro: indice == null ? null : _registros[indice],
        ),
      ),
    );

    // Nulo quando o usuário volta sem salvar.
    if (resultado == null || !mounted) return;

    setState(() {
      if (indice == null) {
        _registros.add(resultado);
      } else {
        _registros[indice] = resultado;
      }
    });
  }

  void _excluir(int indice) {
    setState(() => _registros.removeAt(indice));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estação Meteorológica')),
      body: _registros.isEmpty
          ? const Center(child: Text('Nenhum registro cadastrado.'))
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 88),
              itemCount: _registros.length,
              itemBuilder: (context, indice) {
                final registro = _registros[indice];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.thermostat),
                    title: Text(registro.medicao),
                    subtitle: Text(
                      'Data: ${registro.data}\nLocal: ${registro.local}',
                    ),
                    onTap: () => _abrirFormulario(indice: indice),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      tooltip: 'Excluir',
                      onPressed: () => _excluir(indice),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormulario,
        tooltip: 'Novo registro',
        child: const Icon(Icons.add),
      ),
    );
  }
}
