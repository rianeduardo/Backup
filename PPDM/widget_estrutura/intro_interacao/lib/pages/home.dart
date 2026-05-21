import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Meu App Interativo ||| Rian"),
        centerTitle: true,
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
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                "https://cdn.iconscout.com/icon/free/png-256/free-flutter-logo-icon-svg-download-png-1720090.png",
                width: 150,
                height: 150,
              ),

              SizedBox(height: 25),

              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/form"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 26, 14, 66),
                  minimumSize: Size(300, 50),
                ),
                child: Text(
                  "Responder Formulário",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 25),

              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/contato"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 26, 14, 66),
                  minimumSize: Size(300, 50),
                ),
                child: Text(
                  "Entre em Contato",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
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
