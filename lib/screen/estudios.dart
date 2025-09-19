import 'package:flutter/material.dart';

class Estudio extends StatefulWidget {
  const Estudio({super.key});

  @override
  State<Estudio> createState() => _EstudioState();
}

class _EstudioState extends State<Estudio> {
  // Lista estática de estudios
  final List<Map<String, String>> estudios = [
    {
      'nivel': 'Bachiller',
      'titulo': 'Bachillerato Académico',
      'institucion': 'Colegio Nacional',
      'año': '2010',
    },
    {
      'nivel': 'Tecnólogo',
      'titulo': 'Tecnología en Sistemas',
      'institucion': 'SENA',
      'año': '2014',
    },
    {
      'nivel': 'Profesional',
      'titulo': 'Ingeniería de Sistemas',
      'institucion': 'Universidad Nacional',
      'año': '2018',
    },
    {
      'nivel': 'Especialización',
      'titulo': 'Seguridad Informática',
      'institucion': 'Universidad de los Andes',
      'año': '2020',
    },
    {
      'nivel': 'Maestría',
      'titulo': 'Ciencia de Datos',
      'institucion': 'Universidad Javeriana',
      'año': '2023',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estudios')),
      body: ListView.builder(
        itemCount: estudios.length,
        itemBuilder: (context, index) {
          final estudio = estudios[index];
          return ListTile(
            leading: const Icon(Icons.school, color: Colors.blue),
            title: Text(estudio['titulo']!),
            subtitle: Text(
              '${estudio['nivel']} - ${estudio['institucion']} (${estudio['año']})',
            ),
          );
        },
      ),
    );
  }
}
