import 'package:flutter/material.dart';
import 'package:primeiro_projeto_flutter/pages/home_page.dart';
import 'package:primeiro_projeto_flutter/pages/criar_pessoa_page.dart';
import 'package:primeiro_projeto_flutter/routes/routes.dart';

Map<String, WidgetBuilder> routes = {
  Routes.initialRoute: (BuildContext context) => HomePage(),
  Routes.criarPessoaPage: (BuildContext context) => CriarPesoaPage(),
};
