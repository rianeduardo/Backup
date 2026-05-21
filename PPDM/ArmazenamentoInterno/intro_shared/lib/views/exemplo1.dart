// Usando o [SharedPreferences] para armazenar o [NOME] do usuário!

import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class Exemplo1Page extends StatefulWidget {
  const Exemplo1Page({super.key});

  @override
  State<Exemplo1Page> createState() => _Exemplo1PageState();
}

class _Exemplo1PageState extends State<Exemplo1Page> {
  TextEditingController _nomeInputCtrl = TextEditingController();
  String _nomeSalvo = "";

  // Carrega no ÍNICIO da página:
  @override
  void initState() {
    super.initState();
    _carregarNomeShared();
  }

  // Salvar nome
  _salvarNomeShared() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("nome", _nomeInputCtrl.text.trim());
    _nomeInputCtrl.clear();
    _carregarNomeShared();
  }

  // Buscar nome
  _carregarNomeShared() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _nomeSalvo = prefs.getString("nome") ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Exemplo 1")),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Olá! Seja muito bem-vindo(a) $_nomeSalvo"),
            SizedBox(height: 20),
            TextField(
              controller: _nomeInputCtrl,
              decoration: InputDecoration(labelText: "Digite seu nome..."),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _salvarNomeShared, child: Text("Salvar")),
            SizedBox(height: 20),
            Text("O Nome do Usuário Atual é $_nomeSalvo"),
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
