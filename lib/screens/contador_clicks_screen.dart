import 'package:flutter/material.dart';

class ContadorClicksScreen extends StatefulWidget {
  @override
  _ContadorClicksScreenState createState() => _ContadorClicksScreenState();
}

class _ContadorClicksScreenState extends State<ContadorClicksScreen> {
  int contador = 0;

  void incrementar() {
    setState(() {
      contador++;
    });
  }

  void reiniciar() {
    setState(() {
      contador = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contador de Clics')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.lightBlue[50]!, Colors.lightBlue[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Card(
                color: Colors.lightBlue[200],
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Text(
                    'Clics: $contador',
                    style: TextStyle(fontSize: 32, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightBlueAccent),
                  onPressed: incrementar,
                  child: Text('Incrementar')),
              SizedBox(height: 10),
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent),
                  onPressed: reiniciar,
                  child: Text('Reiniciar')),
            ],
          ),
        ),
      ),
    );
  }
}
