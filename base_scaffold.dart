import 'package:flutter/material.dart';
import 'primera_practica.dart';
import 'segunda_practica.dart';
import 'formulario_practica.dart';
import 'cuarta_practica.dart';
import 'juego_rps.dart';

class BaseScaffold extends StatelessWidget {
  final String titulo;
  final Widget body;
  const BaseScaffold({super.key, required this.titulo, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menú de Prácticas',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              title: const Text("Práctica 1"),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const PrimeraPractica()),
                );
              },
            ),
            ListTile(
              title: const Text("Práctica 2"),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const SegundaPractica()),
                );
              },
            ),
            ListTile(
              title: const Text("Práctica 3"),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const FormularioPractica()),
                );
              },
            ),
            ListTile(
              title: const Text("Práctica 4"),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const CuartaPractica()),
                );
              },
            ),
            const Divider(),
            ListTile(
              title: const Text("Juego: Piedra, Papel o Tijera"),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const JuegoRPS()),
                );
              },
            ),
          ],
        ),
      ),
      body: body,
    );
  }
}
