import 'package:flutter/material.dart';
import 'main.dart';

class PrimeraPractica extends StatelessWidget {
  const PrimeraPractica({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 1'),
        automaticallyImplyLeading:
            true, // asegura que el ícono del Drawer aparezca
      ),
      drawer: const DrawerWidget(), // aquí está el Drawer
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: List.generate(
          10,
          (index) => const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Hola Mundo',
              style: TextStyle(fontSize: 24),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
