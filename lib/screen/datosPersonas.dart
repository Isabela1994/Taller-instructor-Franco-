import 'package:flutter/material.dart';

class DatosPersona extends StatefulWidget {
  const DatosPersona({super.key});

  @override
  State<DatosPersona> createState() => _DatosPersonaState();
}

class _DatosPersonaState extends State<DatosPersona> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Datos Personales')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              //No 
            ),
            const SizedBox(height: 20),
            _info('Nombre', 'Isabela'),
            _info('Apellido', 'Flor'),
            _info('Dirección', 'Calle 2 - Popayan'),
            _info('Telefono', '123456789'),
            _info('Email', 'isabelaflor@gmail.com'),
          ],
        ),
      ),
    );
  }

  Widget _info(String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            '$titulo:',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          Text(valor, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
