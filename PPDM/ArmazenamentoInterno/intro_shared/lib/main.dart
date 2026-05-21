import 'package:flutter/material.dart';
import 'views/home.dart';
import 'views/exemplo1.dart';
import 'views/exemplo2.dart';
import 'views/exemplo3.dart';
import 'package:provider/provider.dart';
import 'theme_controller.dart';
import 'tema.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeController(),
      child: const IntroSharedApp(),
    ),
  );
}

class IntroSharedApp extends StatelessWidget {
  const IntroSharedApp({super.key});

  @override
  Widget build(BuildContext context) {
    final controlador = context.watch<ThemeController>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: controlador.modoEscuro ? ThemeMode.dark : ThemeMode.light,
      theme: TemaFitLife.temaNormal,
      darkTheme: TemaFitLife.temaEscuro,
      home: HomePage(),
      routes: {
        "/tela1": (context) => Exemplo1Page(),
        "/tela2": (context) => Exemplo2Page(),
        "/tela3": (context) => Exemplo3Page(),
      },
    );
  }
}
