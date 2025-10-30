import 'package:flutter/material.dart';
import 'package:primeiro_projeto_flutter/models/criar_pesso_dto.dart';
import 'package:primeiro_projeto_flutter/models/pessoa.dart';
//esse fold, tem como objetivo de fazer delete e criar listas, logo, controller, controlando. 
class PessoaController extends ChangeNotifier {
  List<Pessoa> _pessoas = [];
  List<Pessoa> get pessoas => _pessoas;

  void adicionarPessoa(CriarPessoaDto criarPessoa) {
    final pessoa = Pessoa(
      id: _pessoas.length + 1,
      nome: criarPessoa.nome,
      altura: criarPessoa.altura,
      peso: criarPessoa.peso,
    );

    _pessoas.add(pessoa);
  }

  void removerPessoa(Pessoa pessoa) {
    _pessoas.remove(pessoa);
    notifyListeners();
  }
}
