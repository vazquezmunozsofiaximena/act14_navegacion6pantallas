import 'package:flutter/material.dart';

class Faldas extends StatelessWidget {
  const Faldas({super.key});

  @override
  Widget build(BuildContext context) {
    const Color moradoFuerte = Color(0xFFD1A3FF);
    const Color colorRosa = Color(0xFFFFD1DC);

    final List<Map<String, String>> faldas = [
      {"nombre": "Falda a cuadros", "precio": "\$500", "img": "https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldac.png"},
      {"nombre": "Falda larga", "precio": "\$250", "img": "https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldal.jpg"},
      {"nombre": "Minifalda", "precio": "\$300", "img": "https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldam.jpg"},
      {"nombre": "Falda mezclilla", "precio": "\$199.49", "img": "https://raw.githubusercontent.com/vazquezmunozsofiaximena/Imagenes_Para_Flutter_6J_11-Febrero-2026/refs/heads/main/faldame.png"},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: moradoFuerte,
        leadingWidth: 100,
        leading: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
              onPressed: () => Navigator.pop(context), // Vuelve a Categorías
            ),
            const Icon(Icons.menu, color: Colors.black),
          ],
        ),
        title: const Text("Boutique Moon Sweet", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text("Faldas (Sofia Ximena Vazquez Muñoz 6°J)", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 0.6,
              ),
              itemCount: faldas.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/detalle'), // Va a Detalle
                  child: Container(
                    decoration: BoxDecoration(color: colorRosa, borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      children: [
                        Expanded(child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                          child: Image.network(faldas[index]["img"]!, fit: BoxFit.cover, width: double.infinity),
                        )),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(color: moradoFuerte, borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))),
                          child: Column(
                            children: [
                              Text(faldas[index]["nombre"]!, style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(faldas[index]["precio"]!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}