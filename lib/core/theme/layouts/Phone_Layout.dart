import 'package:flutter/material.dart';

class PhoneLayout extends StatelessWidget {
  const PhoneLayout({super.key, required this.body, this.appBar});

  final Widget body;
  final AppBar? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar ?? null,
      body: SafeArea(
        child: Padding(padding: const EdgeInsets.all(16), child: body),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center_outlined),
            label: 'Ejercicios',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group_outlined),
            label: 'Servicios',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class PhoneLayoutFullScreen extends StatelessWidget {
  const PhoneLayoutFullScreen({super.key, required this.body, this.appBar});

  final Widget body;
  final AppBar? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: appBar ?? null, body: body);
  }
}
