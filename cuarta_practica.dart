import 'package:flutter/material.dart';
import 'base_scaffold.dart';

class CuartaPractica extends StatelessWidget {
  const CuartaPractica({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(
      titulo: "Práctica 4",
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        children: List.generate(
          6,
          (index) => Card(
            color: Colors.primaries[index % Colors.primaries.length],
            child: Center(
              child: Text(
                "Tarjeta ${index + 1}",
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
