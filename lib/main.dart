import 'package:flutter/material.dart';
import 'package:primeiro_projeto_flutter/dependencies/injector.dart';
import 'package:primeiro_projeto_flutter/models/pessoa.dart';
import 'package:primeiro_projeto_flutter/pages/home_page.dart';
import 'package:primeiro_projeto_flutter/routes/router.dart';
import 'package:primeiro_projeto_flutter/routes/routes.dart';
import 'package:primeiro_projeto_flutter/widgets/lista_pessoas.dart';
import 'package:primeiro_projeto_flutter/widgets/pessoa.listtile.dart';
import 'package:primeiro_projeto_flutter/widgets/stateless_widget.dart';

void main() {
  injector();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Routes
          .initialRoute, //aqui criamos uma rota para entrar em outra pagina
      routes: routes,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 30, 56, 175),
        ),
        textTheme: TextTheme(
          titleMedium: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
