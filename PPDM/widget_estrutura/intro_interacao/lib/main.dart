import 'package:flutter/material.dart';
import 'package:intro_interacao/pages/home.dart';
import 'package:intro_interacao/pages/form.dart';
import 'package:intro_interacao/pages/contato.dart';

void main() {
  runApp(
    MaterialApp(
      // Rotas Navegação
      routes: {
        "/": (context) => HomePage(),
        "/contato": (context) => ContactPage(),
        "/form": (context) => FormPage(),
      },
      initialRoute: "/",
      debugShowCheckedModeBanner: false,
    ),
  );
}
