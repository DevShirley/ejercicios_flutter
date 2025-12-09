import 'package:flutter/material.dart';

class ConversorMonedasScreen extends StatefulWidget {
  @override
  _ConversorMonedasScreenState createState() => _ConversorMonedasScreenState();
}

class _ConversorMonedasScreenState extends State<ConversorMonedasScreen> {
  final usdController = TextEditingController();
  double? cop;

  void convertir() {
    final usd = double.tryParse(usdController.text);
    if (usd != null) {
      setState(() {
        cop = usd * 5000;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Conversor de Monedas')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange[50]!, Colors.orange[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: usdController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Dólares (USD)',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent),
              onPressed: convertir,
              child: Text('Convertir a COP'),
            ),
            SizedBox(height: 20),
            if (cop != null)
              Card(
                color: Colors.orange[200],
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Equivalente en COP: ${cop!.toStringAsFixed(0)}',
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
