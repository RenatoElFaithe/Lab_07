import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tercera Pantalla'),
        backgroundColor: Colors.red,
      ),
      body: const Center(
        child: Text(
          '¡Hola desde la Tercera Pantalla!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}