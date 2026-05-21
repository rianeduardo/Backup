import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme_controller.dart';

class Exemplo2Page extends StatelessWidget {
  const Exemplo2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final controlador = context.watch<ThemeController>();
    return Scaffold(
      appBar: AppBar(title: Text("Exemplo 2")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Tema atual: ${controlador.modoEscuro ? "[ ESCURO ]" : "[ CLARO ]"}",
            ),
            SizedBox(height: 20),
            Switch(
              value: controlador.modoEscuro,
              onChanged: (_) => controlador.toggleTheme(),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Voltar"),
            ),
          ],
        ),
      ),
    );
  }
}
