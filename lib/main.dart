import 'package:flutter/material.dart';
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
      // Definición de las rutas para conectar los archivos
      initialRoute: '/',
      routes: {
        '/': (context) => const Categorias(),
        '/faldas': (context) => const Faldas(),
        '/detalle': (context) => const Detalle(),
      },
    );
  }
}