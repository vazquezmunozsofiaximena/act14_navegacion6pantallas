import 'package:flutter/material.dart';

class Detalle extends StatefulWidget {
  const Detalle({super.key});

  @override
  State<Detalle> createState() => _Detalle();
}

class _Detalle extends State<Detalle> {
  String tallaSeleccionada = 'S';

  @override
  Widget build(BuildContext context) {
    const Color moradoFuerte = Color(0xFFD1A3FF);
    const Color colorRosaTallas = Color(0xFFFFD1DC);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 25),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Imagen con flex menor (flex: 2 en lugar de 3) para hacerla más chica
          Expanded(
            flex: 2,
            child: Image.network(
              'https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldac.png',
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nombre y Precio en la misma línea
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Falda a cuadros", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      const Text("\$500", style: TextStyle(color: Colors.red, fontSize: 26, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // Talla arriba y botones abajo
                  const Text("Talla:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _botonTalla("S", colorRosaTallas),
                      _botonTalla("M", colorRosaTallas),
                      _botonTalla("L", colorRosaTallas),
                    ],
                  ),
                  
                  const SizedBox(height: 25),
                  const Text("Descripción (Sofia Ximena Vazquez Muñoz 6°J)", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    "Un clasico que nunca falla. Para un look universitario y chic",
                    style: TextStyle(color: Colors.black87, fontSize: 15, height: 1.4),
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: moradoFuerte,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      ),
                      child: const Text("AGREGAR AL CARRITO", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _botonTalla(String talla, Color rosa) {
    bool seleccionada = tallaSeleccionada == talla;
    return GestureDetector(
      onTap: () => setState(() => tallaSeleccionada = talla),
      child: Container(
        margin: const EdgeInsets.only(right: 15), // Margen a la derecha para separar
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: seleccionada ? rosa : Colors.grey[100],
          shape: BoxShape.circle,
          border: Border.all(color: seleccionada ? Colors.black : Colors.transparent, width: 2),
        ),
        child: Center(
          child: Text(talla, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}