import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Primera Pantalla'),
        backgroundColor: Colors.blue,
      ),
      body: const Center(
        child: Text(
          '¡Hola desde la Primera Pantalla!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}