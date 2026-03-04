import 'package:flutter/material.dart';
import 'package:myapp/paginas/login.dart';
import 'package:myapp/paginas/home.dart';
import 'package:myapp/paginas/categorias.dart';
import 'package:myapp/paginas/faldas.dart';
import 'package:myapp/paginas/detalle.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Boutique Moon Sweet',
      // El Login será la primera pantalla
      initialRoute: '/login', 
      routes: {
        '/login': (context) => const Login(),
        '/home': (context) => const Home(),
        '/categorias': (context) => const Categorias(),
        '/faldas': (context) => const Faldas(),
        '/detalle': (context) => const Detalle(),
      },
    );
  }
}