import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Variable para controlar si el menú está abierto o cerrado
  bool menuAbierto = false;

  @override
  Widget build(BuildContext context) {
    const Color rosaPastel = Color(0xFFFFD1DC);
    const Color moradoBarra = Color(0xFFD1A3FF);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // --- 1. CAPA DEL FONDO: CONTENIDO DE LA BOUTIQUE ---
          Positioned.fill(
            top: 80, // Espacio para que no lo tape el AppBar
            bottom: 60, // Espacio para que no lo tape el BottomBar
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Banner Texto e Imagen
                  Container(
                    height: 200,
                    color: const Color(0xFFF9F0FF),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(left: 20),
                            child: Text("Las mejores\ncompras de\nInvierno",
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ),
                        ),
                        Expanded(
                          child: Image.network(
                            'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/images.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Texto de 3 líneas
                  const Padding(
                    padding: EdgeInsets.all(30),
                    child: Column(
                      children: [
                        Text("Boutique Moon Sweet", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Text("Las mejores prendas", style: TextStyle(color: Colors.grey)),
                        Text("para las mejores", style: TextStyle(color: Colors.grey)),
                        Text("ocasiones !!", style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                  // Productos
                  GridView.count(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  crossAxisCount: 2,
  padding: const EdgeInsets.symmetric(horizontal: 20),
  crossAxisSpacing: 15,
  mainAxisSpacing: 15,
  childAspectRatio: 0.75,
  children: [
    // PRODUCTO 1
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: const DecorationImage(
                image: NetworkImage('https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldac.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text("Falda Cuadros", style: TextStyle(fontWeight: FontWeight.bold)),
        const Text("\$500", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
      ],
    ),
    // PRODUCTO 2
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              image: const DecorationImage(
                                image: NetworkImage('https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/images.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text("Ropa Invierno", style: TextStyle(fontWeight: FontWeight.bold)),
                        const Text("\$850", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                )
                ],
              ),
            ),
          ),

          // --- 2. CAPA MEDIA: EL MENU ROSA (Aparece y desaparece) ---
         if (menuAbierto)
            Positioned(
              top: 80, bottom: 80, left: 0,
              width: MediaQuery.of(context).size.width * 0.7,
              child: Container(
                color: rosaPastel,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    ListTile(
                      leading: const Icon(Icons.home),
                      title: const Text("Home"),
                      onTap: () => setState(() => menuAbierto = false),
                    ),
                    const Divider(color: Colors.black26, indent: 20, endIndent: 20),
                    ListTile(
                      leading: const Icon(Icons.grid_view),
                      title: const Text("Categorías"),
                      onTap: () {
                        setState(() => menuAbierto = false);
                        Navigator.pushNamed(context, '/categorias'); // Asegúrate que esta ruta existe
                      },
                    ),
                    const Divider(color: Colors.black26, indent: 20, endIndent: 20),
                    const ListTile(leading: Icon(Icons.list), title: Text("Pedidos")),
                    const Divider(color: Colors.black26, indent: 20, endIndent: 20),
                    const ListTile(leading: Icon(Icons.account_circle_outlined), title: Text("Cerrar Sesión")),
                  ],
                ),
              ),
            ),

          // --- 3. CAPA SUPERIOR: ENCABEZADO (APPBAR) ---
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 80,
            child: Container(
              color: moradoBarra,
              padding: const EdgeInsets.only(top: 25),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.menu, color: Colors.black),
                    onPressed: () {
                      setState(() {
                        menuAbierto = !menuAbierto; // Abre/Cierra el menú
                      });
                    },
                  ),
                  const Expanded(
                    child: Center(
                      child: Text("Boutique Moon Sweet",
                          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 48), // Espacio para equilibrar el icono
                ],
              ),
            ),
          ),

          // --- 4. CAPA SUPERIOR: BARRA DE ABAJO (BOTTOM BAR) ---
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 80,
            child: Container(
              color: moradoBarra,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.home_filled, size: 35, color: Colors.black),
                  Icon(Icons.shopping_cart_outlined, size: 35, color: Colors.black),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widgets rápidos
  

}