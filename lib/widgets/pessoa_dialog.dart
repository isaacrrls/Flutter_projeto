//dialogo com o user, no qual, tem o objetivo, de abrir um popup na tela

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart' show GetIt;
import 'package:primeiro_projeto_flutter/controllers/pessoa_controller.dart';
import 'package:primeiro_projeto_flutter/extensions/string_extensions.dart';
import 'package:primeiro_projeto_flutter/models/pessoa.dart';
import 'package:primeiro_projeto_flutter/widgets/default_dialog_container.dart';

class PessoaDialog extends StatelessWidget {
  final Pessoa pessoa;
  const PessoaDialog({super.key, required this.pessoa});

  @override
  Widget build(BuildContext context) {
    final pessoaController = GetIt.instance<PessoaController>();
    return AlertDialog(
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 223, 4, 4),
              ),
              onPressed: () {
                pessoaController.removerPessoa(pessoa);
                Navigator.of(context).pop();
              },

              child: Text("Excluir", style: TextStyle(color: Colors.black)),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 104, 156, 216),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },

              child: Text("Fechar", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ],
      content: IntrinsicHeight(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Informações do Usuário"),
            SizedBox(height: 8),
            DefaultDialogContainer(child: Text("Id: ${pessoa.id}")),
            DefaultDialogContainer(child: Text("Nome: ${pessoa.nome}")),
            DefaultDialogContainer(
              child: Text("Peso: ${pessoa.peso.paraPeso()}"),
            ),
            DefaultDialogContainer(
              child: Text("altura: ${pessoa.altura.paraAltura()}"),
            ),
          ],
        ),
      ),
    );
  }
}
