import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:primeiro_projeto_flutter/models/criar_pesso_dto.dart';

class CriarPesoaPage extends StatefulWidget {
  const CriarPesoaPage({super.key});

  @override
  State<CriarPesoaPage> createState() => _CriarPesoaPageState();
}

class _CriarPesoaPageState extends State<CriarPesoaPage> {
  final gap = SizedBox(height: 16);
  final nomeController = TextEditingController();
  final pesoControler = TextEditingController();
  final alturaController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cadastro de Pessoas."),
        backgroundColor: const Color.fromARGB(255, 12, 70, 172),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value?.isEmpty == true) {
                    return "Por favor, preencha o nome";
                  }
                  return null;
                },
                controller: nomeController,
                decoration: InputDecoration(
                  label: Text("Nome completo"),
                  border: OutlineInputBorder(),
                ),
              ),
              gap,
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^\d+[,]?\d{0,1}'),
                  ), // I do this for no ",";
                ],
                validator: (value) {
                  if (value?.isEmpty == true) {
                    return "Por favor, preencha o peso";
                  }
                  return null;
                },
                controller: pesoControler,
                decoration: InputDecoration(
                  label: Text("Peso"),
                  border: OutlineInputBorder(),
                  suffixText: "Kg  (Ex: 72,5)",
                ),
              ),
              gap,
              TextFormField(
                keyboardType: TextInputType.number, //type just numbers
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ], //type just numbers
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value?.isEmpty == true) {
                    return "Por favor, preencha a altura";
                  }
                  return null;
                },
                controller: alturaController,
                decoration: InputDecoration(
                  label: Text("Altura"),
                  border: OutlineInputBorder(),
                  suffixText: "Cm (Ex: 180)",
                ),
              ),
              gap,
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 12, 70, 172),
                      ),
                      onPressed: () {
                        if (formKey.currentState?.validate() == true) {
                          final criarPessoa = CriarPessoaDto(
                            nome: nomeController.text,
                            altura: int.parse(alturaController.text),
                            peso: double.parse(
                              pesoControler.text.replaceAll(",", "."),
                            ),
                          );
                          Navigator.of(context).pop(
                            criarPessoa,
                          ); //quando eu preencher salve, feche e atualiza a lista de pessoas
                        }
                      },
                      child: Text("Salvar"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override //liberar memoria
  void dispose() {
    nomeController.dispose();
    pesoControler.dispose();
    alturaController.dispose();
    super.dispose();
  }
}
