import 'package:flutter/material.dart';
import 'package:primeiro_projeto_flutter/extensions/string_extensions.dart';
import 'package:primeiro_projeto_flutter/models/pessoa.dart';

class pessoaListTile extends StatefulWidget {
  final Pessoa pessoa;
  const pessoaListTile({super.key, required this.pessoa});

  @override
  State<pessoaListTile> createState() => _pessoaListTileState();
}

class _pessoaListTileState extends State<pessoaListTile> {
  @override
  void initState() {
    print("Iniciando pessoa: ${widget.pessoa.id}");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 10, 226, 190),
      child: ListTile(
        leading: Text("Id: ${widget.pessoa.id}",),
        title: Text(widget.pessoa.nome),
        subtitle: Text("Peso: ${widget.pessoa.peso.paraPeso()} Kg"),
        trailing: Text("Altura: ${widget.pessoa.altura.toStringAsFixed(1)} cm"),
      ),
    );
  }

  @override
  void dispose() {
      print("Removendo pessoa: ${widget.pessoa.id}");
    super.dispose();
  }
}
