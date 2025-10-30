import 'package:get_it/get_it.dart';
import 'package:primeiro_projeto_flutter/controllers/pessoa_controller.dart';

void injector() {
  GetIt.instance.registerSingleton<PessoaController>(PessoaController());
}
