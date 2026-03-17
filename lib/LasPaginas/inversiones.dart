import 'package:flutter/material.dart';

class PantallaInversiones extends StatelessWidget {
  const PantallaInversiones({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inversiones')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://raw.githubusercontent.com/EdgarOrozco21/imagenes-para-flutter-6-j-11-02-26/refs/heads/main/ingresos2.jpg',
                  width: 200, height: 200, fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const Text('Rendimiento del Mercado', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}