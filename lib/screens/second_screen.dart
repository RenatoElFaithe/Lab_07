import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Segunda Pantalla'),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text(
          '¡Hola desde la Segunda Pantalla!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}