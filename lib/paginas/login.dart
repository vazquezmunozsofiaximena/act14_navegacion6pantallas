import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    const Color moradoFuerte = Color(0xFFD1A3FF);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack( // Quitamos el SafeArea para que las líneas toquen la orilla real
        children: [
          
          // --- 1. TÍTULO Y LÍNEA (PEGADOS ARRIBA A LA DERECHA) ---
          Positioned(
            top: 60, // Ajusta esto según qué tan arriba lo quieras
            right: 0, // <--- Cero para que toque la orilla derecha
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Padding(
                  padding: EdgeInsets.only(right: 20, bottom: 8),
                  child: Text(
                    "Iniciar Sesión",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                // Línea negra que sale desde la derecha
                Container(
                  width: 200, // Largo de la línea del título
                  height: 2,
                  color: Colors.black,
                ),
              ],
            ),
          ),

          // --- 2. USUARIO Y CONTRASEÑA (PEGADOS A LA ORILLA IZQUIERDA) ---
          Positioned(
            top: 250,
            left: 0, // <--- Cero para que la línea nazca de la orilla izquierda
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 30),
                  child: Text("Sofi X", style: TextStyle(fontSize: 22)),
                ),
                const SizedBox(height: 5),
                // Línea que sale de la orilla izquierda
                Container(
                  width: 250, // Largo de la línea de usuario
                  height: 2,
                  color: Colors.black,
                ),
                
                const SizedBox(height: 80), // Espacio entre campos
                
                const Padding(
                  padding: EdgeInsets.only(left: 30),
                  child: Text("***********", style: TextStyle(fontSize: 22, letterSpacing: 4)),
                ),
                const SizedBox(height: 5),
                // Línea que sale de la orilla izquierda
                Container(
                  width: 250, // Largo de la línea de contraseña
                  height: 2,
                  color: Colors.black,
                ),
              ],
            ),
          ),

          // --- 3. BOTÓN (ABAJO A LA DERECHA) ---
          Positioned(
            bottom: 60,
            right: 30,
            child: GestureDetector(
              onTap: () => Navigator.pushReplacementNamed(context, '/home'),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                decoration: BoxDecoration(
                  color: moradoFuerte,
                  borderRadius: BorderRadius.circular(35), // Forma ovalada
                  border: Border.all(color: Colors.black, width: 1.5),
                ),
                child: const Text(
                  "Iniciar Sesión",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}