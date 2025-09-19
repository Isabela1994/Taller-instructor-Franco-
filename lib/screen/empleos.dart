import 'package:flutter/material.dart';

class Empleo extends StatefulWidget {
  const Empleo({super.key});

  @override
  State<Empleo> createState() => _EmpleoState();
}

class _EmpleoState extends State<Empleo> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> Empleos = [
      {'empresa': 'empresa 1', 'cargo': 'desarrollador', 'año': '2024-2025'},
      {'empresa': 'empresa 2', 'cargo': 'analista', 'año': '2022-2023'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Empleos')),
      body: ListView.builder(
        itemCount: Empleos.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.work, color: Colors.blue),
            title: Text(Empleos[index]['cargo']!),
            subtitle: Text(
              '${Empleos[index]['empresa']} (${Empleos[index]['año']})',
            ),
          );
        },
      ),
    );
  }
}
