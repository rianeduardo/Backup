import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  // Atributos
  String _nome = "";
  String _email = "";
  String _senha = "";
  bool _esconderSenha = true;
  String _confirmarSenha = "";
  bool _aceitarTermos = false;
  String _sexo = "Feminino";
  double _idade = 18;
  List<String> _interesses = [];
  String _cidade = "Americana";

  // Chave GLOBAL de validação do nosso form
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Formulário ||| Rian"),
        leading: IconButton(
          onPressed: () => Navigator.pushNamed(context, "/"),
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 26, 14, 66),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsetsGeometry.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Cadastro Flutter",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 25),

              Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: "Digite seu Nome",
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) => setState(() {
                          _nome = value;
                        }),
                        validator: (value) =>
                            value!.isEmpty ? "Campo Obrigatório!" : null,
                      ),

                      SizedBox(height: 25),

                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "Digite seu E-mail",
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) => setState(() {
                          _email = value;
                        }),
                        validator: (value) => value!.contains("@")
                            ? null
                            : "Formato Inválido! / Campo Obrigatório!",
                      ),

                      SizedBox(height: 25),

                      TextFormField(
                        keyboardType: TextInputType.visiblePassword,
                        decoration: InputDecoration(
                          labelText: "Digite sua Senha",
                          border: OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _esconderSenha
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.black,
                            ),
                            onPressed: () => setState(() {
                              _esconderSenha = !_esconderSenha;
                            }),
                          ),
                        ),
                        onChanged: (value) => setState(() {
                          _senha = value;
                        }),
                        validator: (value) =>
                            value!.length >= 6 ? null : "Senha Pequena Demais!",
                        obscureText: _esconderSenha ? true : false,
                      ),

                      SizedBox(height: 25),

                      TextFormField(
                        keyboardType: TextInputType.visiblePassword,
                        decoration: InputDecoration(
                          labelText: "Confirme sua Senha",
                          border: OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _esconderSenha
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.black,
                            ),
                            onPressed: () => setState(() {
                              _esconderSenha = !_esconderSenha;
                            }),
                          ),
                        ),
                        onChanged: (value) => setState(() {
                          _confirmarSenha = value;
                        }),
                        validator: (value) =>
                            value! == _senha ? null : "Senhas Incompátiveis",
                        obscureText: _esconderSenha ? true : false,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
