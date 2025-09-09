import 'package:flutter/material.dart';
import 'main.dart';

class SegundaPractica extends StatefulWidget {
  const SegundaPractica({super.key});

  @override
  State<SegundaPractica> createState() => _SegundaPracticaState();
}

class _SegundaPracticaState extends State<SegundaPractica> {
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 2'),
        automaticallyImplyLeading: true, // asegura el ícono del Drawer
      ),
      drawer: const DrawerWidget(), // Drawer disponible
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: List.generate(
                contador,
                (index) => const Text(
                  'Hola Mundo',
                  style: TextStyle(fontSize: 24),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (contador < 10) contador++;
                });
              },
              child: const Text('Mostrar Hola Mundo'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  contador = 0;
                });
              },
              child: const Text('Reiniciar'),
            ),
          ],
        ),
      ),
    );
  }
}
