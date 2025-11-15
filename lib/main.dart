import 'package:flutter/material.dart';
import 'screens/first_screen.dart';
import 'screens/second_screen.dart';
import 'screens/third_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Múltiples Pantallas',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      // Definición de las rutas (Routes)
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/first': (context) => const FirstScreen(),
        '/second': (context) => const SecondScreen(),
        '/third': (context) => const ThirdScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de elementos finitos 
    final List<Map<String, String>> screens = [
      {'title': 'Ir a Pantalla UNO', 'route': '/first'},
      {'title': 'Ir a Pantalla DOS', 'route': '/second'},
      {'title': 'Ir a Pantalla TRES', 'route': '/third'},
      {'title': 'Otro Elemento de Lista', 'route': '/first'}, // Elemento extra
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Acceso a Varios Screens'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: ListView.builder( // Uso de ListView [cite: 6]
        itemCount: screens.length,
        itemBuilder: (context, index) {
          final screen = screens[index];
          return ListTile( // Uso de ListTile [cite: 7]
            leading: const Icon(Icons.arrow_right),
            title: Text(screen['title']!),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navegación (Enrutamiento) al menos a 3 pantallas distintas [cite: 26]
              Navigator.pushNamed(context, screen['route']!);
            },
          );
        },
      ),
    );
  }
}