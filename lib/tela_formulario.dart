import 'package:flutter/material.dart';

import 'registro.dart';

class TelaFormulario extends StatefulWidget {
  final Registro? registro;

  const TelaFormulario({super.key, this.registro});

  @override
  State<TelaFormulario> createState() => _TelaFormularioState();
}

class _TelaFormularioState extends State<TelaFormulario> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _medicao;
  late final TextEditingController _data;
  late final TextEditingController _local;

  @override
  void initState() {
    super.initState();
    _medicao = TextEditingController(text: widget.registro?.medicao);
    _data = TextEditingController(text: widget.registro?.data);
    _local = TextEditingController(text: widget.registro?.local);
  }

  @override
  void dispose() {
    _medicao.dispose();
    _data.dispose();
    _local.dispose();
    super.dispose();
  }

  // Rejeita campos vazios ou preenchidos apenas com espaços.
  String? _obrigatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(
      context,
      Registro(
        medicao: _medicao.text.trim(),
        data: _data.text.trim(),
        local: _local.text.trim(),
      ),
    );
  }

  Widget _campo(String rotulo, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: rotulo,
          border: const OutlineInputBorder(),
        ),
        validator: _obrigatorio,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.registro == null ? 'Novo registro' : 'Editar registro',
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _campo('Medição', _medicao),
              _campo('Data', _data),
              _campo('Local', _local),
              FilledButton(onPressed: _salvar, child: const Text('Salvar')),
            ],
          ),
        ),
      ),
    );
  }
}
