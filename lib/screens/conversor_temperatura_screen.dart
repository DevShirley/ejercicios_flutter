import 'package:flutter/material.dart';

class ConversorTemperaturaScreen extends StatefulWidget {
  @override
  _ConversorTemperaturaScreenState createState() =>
      _ConversorTemperaturaScreenState();
}

class _ConversorTemperaturaScreenState
    extends State<ConversorTemperaturaScreen> {
  final celsiusController = TextEditingController();
  double? fahrenheit;

  void convertir() {
    final celsius = double.tryParse(celsiusController.text);
    if (celsius != null) {
      setState(() {
        fahrenheit = celsius * 9 / 5 + 32;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Conversor de Temperatura')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red[50]!, Colors.red[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: celsiusController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Celsius',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: convertir,
              child: Text('Convertir'),
            ),
            SizedBox(height: 20),
            if (fahrenheit != null)
              Card(
                color: Colors.red[200],
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Fahrenheit: ${fahrenheit!.toStringAsFixed(2)}',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
