import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Exemplo3Page extends StatefulWidget {
  const Exemplo3Page({super.key});

  @override
  State<Exemplo3Page> createState() => _Exemplo3PageState();
}

class _Exemplo3PageState extends State<Exemplo3Page> {
  final TextEditingController _inputTarefa = TextEditingController();
  String? _nome;
  late SharedPreferences _prefs;
  List<String> _tarefas = [];

  @override
  void initState() {
    super.initState();
    _loadTarefas();
  }

  Future<void> _loadTarefas() async {
    _prefs = await SharedPreferences.getInstance();
    _nome = _prefs.getString("nome");
    setState(() {
      _tarefas = _prefs.getStringList("tarefas+$_nome") ?? [];
    });
  }

  Future<void> _savePreferences() async {
    _prefs = await SharedPreferences.getInstance();
    _nome = _prefs.getString("nome");
    await _prefs.setStringList("tarefas+$_nome", _tarefas);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de Tarefas do $_nome")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _inputTarefa,
              decoration: InputDecoration(labelText: "Digite a tarefa aqui"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  final tarefa = _inputTarefa.text.trim();
                  if (tarefa.isNotEmpty) {
                    _tarefas.add(tarefa);
                    _inputTarefa.clear();
                    _savePreferences();
                  }
                });
              },
              child: Text("Adicionar"),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _tarefas.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_tarefas[index]),
                    onLongPress: () {
                      setState(() {
                        _tarefas.removeAt(index);
                        _savePreferences();
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
