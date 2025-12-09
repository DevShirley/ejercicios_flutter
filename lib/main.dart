import 'package:flutter/material.dart';
import 'screens/imc_screen.dart';
import 'screens/conversor_monedas_screen.dart';
import 'screens/contador_clicks_screen.dart';
import 'screens/conversor_temperatura_screen.dart';
import 'screens/saludo_screen.dart';

void main() => runApp(EjerciciosApp());

class EjerciciosApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicios Flutter',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  final ejercicios = [
    {
      "titulo": "Calculadora de IMC",
      "color": Colors.pinkAccent,
      "icono": Icons.fitness_center,
      "pantalla": ImcScreen(),
    },
    {
      "titulo": "Conversor de Monedas",
      "color": Colors.orangeAccent,
      "icono": Icons.monetization_on,
      "pantalla": ConversorMonedasScreen(),
    },
    {
      "titulo": "Contador de Clics",
      "color": Colors.lightBlueAccent,
      "icono": Icons.add_circle,
      "pantalla": ContadorClicksScreen(),
    },
    {
      "titulo": "Conversor de Temperatura",
      "color": Colors.redAccent,
      "icono": Icons.thermostat,
      "pantalla": ConversorTemperaturaScreen(),
    },
    {
      "titulo": "Saludo Personalizado",
      "color": Colors.greenAccent,
      "icono": Icons.person,
      "pantalla": SaludoScreen(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicios Flutter'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: ejercicios.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16),
          itemBuilder: (context, index) {
            final ejercicio = ejercicios[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => ejercicio["pantalla"] as Widget));
              },
              child: Card(
                color: ejercicio["color"] as Color,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 8,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      ejercicio["icono"] as IconData,
                      size: 50,
                      color: Colors.white,
                    ),
                    SizedBox(height: 10),
                    Text(
                      ejercicio["titulo"] as String,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
