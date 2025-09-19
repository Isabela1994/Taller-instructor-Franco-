import 'package:flutter/material.dart';
import 'package:flutter_application_5/screen/datosPersonas.dart';
import 'package:flutter_application_5/screen/empleos.dart';
import 'package:flutter_application_5/screen/estudios.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hoja de Vida'),
        backgroundColor: const Color.fromARGB(255, 105, 202, 240),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color.fromARGB(255, 105, 202, 240)),
              accountName: const Text('Usuario'),
              accountEmail: const Text('isabelaflor@gmail.com'),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Color.fromARGB(255, 76, 77, 78),
                child: Icon(Icons.person, size: 40, color: Color.fromARGB(255, 69, 188, 243)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Inicio'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Menu()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Panel de Usuario'),
              onTap: () {
                // Navegar o mostrar algo aquí
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Acerca de'),
              onTap: () {
                // Mostrar acerca de
              },
            ),
            ListTile(
              leading: const Icon(Icons.mail),
              title: const Text('Correo'),
              onTap: () {
                // Acción de correo
              },
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Seleccione una sección:',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildMenuCard(
            context,
            icon: Icons.person,
            title: 'Datos Personales',
            destination: const DatosPersona(),
          ),
          const SizedBox(height: 10),
          _buildMenuCard(
            context,
            icon: Icons.school,
            title: 'Estudios',
            destination: const Estudio(),
          ),
          const SizedBox(height: 10),
          _buildMenuCard(
            context,
            icon: Icons.work,
            title: 'Empleos',
            destination: const Empleo(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context,
      {required IconData icon,
      required String title,
      required Widget destination}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => destination),
          );
        },
      ),
    );
  }
}
