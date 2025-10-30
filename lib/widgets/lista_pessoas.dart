import 'package:flutter/material.dart';
import 'package:primeiro_projeto_flutter/mock/gerar_pessoas.dart';
import 'package:primeiro_projeto_flutter/models/pessoa.dart';
import 'package:primeiro_projeto_flutter/widgets/custom_person_title.dart';
import 'package:primeiro_projeto_flutter/widgets/pessoa.listtile.dart';

class ListaPessoas extends StatelessWidget {
  final List<Pessoa> pessoas;
 
  const ListaPessoas({
    super.key, 
    required this.pessoas,

    });

  @override
  Widget build(BuildContext context) {
    if(pessoas.isEmpty){
      return Center(child: Text(
        "Nenhuma pessoa cadastrada...", 
        style: TextStyle(fontSize: 20)),);
    }
    return ListView.builder(
      itemCount: pessoas.length,
      itemBuilder: (context, index) {
        return CustomPersonTile(pessoa: pessoas[index],
        );
      },
    );
  }
}
