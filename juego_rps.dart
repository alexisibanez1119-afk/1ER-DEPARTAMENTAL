import 'dart:math';
import 'package:flutter/material.dart';
import 'base_scaffold.dart';

class JuegoRPS extends StatefulWidget {
  const JuegoRPS({super.key});

  @override
  State<JuegoRPS> createState() => _JuegoRPSState();
}

class _JuegoRPSState extends State<JuegoRPS> {
  final opciones = ["Piedra", "Papel", "Tijera"];
  String eleccionUsuario = "";
  String eleccionApp = "";
  String resultado = "";
  int puntosUsuario = 0;
  int puntosApp = 0;

  void jugar(String opcion) {
    final random = Random();
    String app = opciones[random.nextInt(3)];
    String res = "";

    if (opcion == app) {
      res = "Empate";
    } else if ((opcion == "Piedra" && app == "Tijera") ||
        (opcion == "Papel" && app == "Piedra") ||
        (opcion == "Tijera" && app == "Papel")) {
      res = "¡Ganaste!";
      puntosUsuario++;
    } else {
      res = "Perdiste";
      puntosApp++;
    }

    setState(() {
      eleccionUsuario = opcion;
      eleccionApp = app;
      resultado = res;
    });
  }

  void reiniciar() {
    setState(() {
      puntosUsuario = 0;
      puntosApp = 0;
      eleccionUsuario = "";
      eleccionApp = "";
      resultado = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      titulo: "Juego: Piedra, Papel o Tijera",
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Elige tu jugada:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => jugar("Piedra"),
                  child: const Text("🪨 Piedra"),
                ),
                ElevatedButton(
                  onPressed: () => jugar("Papel"),
                  child: const Text("📄 Papel"),
                ),
                ElevatedButton(
                  onPressed: () => jugar("Tijera"),
                  child: const Text("✂️ Tijera"),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              "Tu elección: $eleccionUsuario",
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              "App eligió: $eleccionApp",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(
              resultado,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            Text("Marcador", style: const TextStyle(fontSize: 22)),
            Text(
              "Usuario: $puntosUsuario - App: $puntosApp",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: reiniciar,
              child: const Text("Reiniciar marcador"),
            ),
          ],
        ),
      ),
    );
  }
}
