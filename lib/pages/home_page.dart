import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:primeiro_projeto_flutter/controllers/pessoa_controller.dart';
import 'package:primeiro_projeto_flutter/extensions/string_extensions.dart';
import 'package:primeiro_projeto_flutter/models/criar_pesso_dto.dart';
import 'package:primeiro_projeto_flutter/models/pessoa.dart';
import 'package:primeiro_projeto_flutter/pages/criar_pessoa_page.dart';
import 'package:primeiro_projeto_flutter/routes/routes.dart';
import 'package:primeiro_projeto_flutter/widgets/lista_pessoas.dart'
    show ListaPessoas;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final pessoaController = GetIt.instance<PessoaController>();

  @override
  void initState() {
    pessoaController.addListener(
      () {
        setState(() {});
      });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Nomes Cadastrados."),
        backgroundColor: const Color.fromARGB(255, 12, 70, 172),
      ),
      body: ListaPessoas(pessoas: pessoaController.pessoas),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 34, 4, 207),
        onPressed: () async {
          final result = await Navigator.of(
            context,
          ).pushNamed(Routes.criarPessoaPage);

          if (result != null) {
            final pessoaDto = result as CriarPessoaDto;
            pessoaController.adicionarPessoa(pessoaDto);

            setState(() {});
          }
          print("resultado: $result");
          // context.pushNamed(Routes.criarPessoaPage);

          // Navigator.of(context).pushAndRemoveUntil(
          //   MaterialPageRoute(
          //     builder: (context) {
          //       return NovaPagina();
          //     },
          //   ),
          //   (route) => false,
          // );
        },
        child: Icon(Icons.navigate_next),
      ),
    );
  }
}
