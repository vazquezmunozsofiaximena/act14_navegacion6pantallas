import 'package:flutter/material.dart';

class Categorias extends StatelessWidget {
  const Categorias({super.key});

  @override
  Widget build(BuildContext context) {
    const Color moradoBarra = Color(0xFFD1A3FF);
    const Color colorRosaBotones = Color(0xFFFFD1DC);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: moradoBarra,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text(
          "Boutique Moon Sweet",
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(25, 20, 25, 10),
              child: Text(
                "Categorías (Sofia Ximena Vazquez Muñoz 6°J)",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  // Altura reducida de 160 a 100 y texto más pequeño
                  _crearBoton(context, "VESTIDOS", colorRosaBotones, '/'),
                  const SizedBox(height: 15),
                  _crearBoton(context, "FALDAS", colorRosaBotones, '/faldas'),
                  const SizedBox(height: 15),
                  _crearBoton(context, "TOPS", colorRosaBotones, '/'),
                  const SizedBox(height: 15),
                  _crearBoton(context, "JEANS", colorRosaBotones, '/'),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: moradoBarra,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled, size: 30), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart, size: 30), label: ""),
        ],
      ),
    );
  }

  Widget _crearBoton(BuildContext context, String texto, Color color, String ruta) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, ruta),
      child: Container(
        width: double.infinity,
        height: 100, // <--- Botón más pequeño
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25), // <--- Bordes un poco menos pronunciados
        ),
        child: Center(
          child: Text(
            texto,
            style: const TextStyle(
              fontSize: 18, // <--- Texto más pequeño
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}