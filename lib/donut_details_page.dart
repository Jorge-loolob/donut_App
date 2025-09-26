// lib/donut_details_page.dart
import 'package:flutter/material.dart';

class DonutDetailsPage extends StatelessWidget {
  final String donutFlavor;
  final String donutPrice;
  final Color donutColor; // Changed to Color
  final String imageName;

  const DonutDetailsPage({
    super.key,
    required this.donutFlavor,
    required this.donutPrice,
    required this.donutColor,
    required this.imageName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(donutFlavor),
        backgroundColor: donutColor,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          children: [
            // Imagen
            Image.asset(imageName, height: 200),
            
            const SizedBox(height: 20),

            // Sabor y precio
            Text(
              'Sabor: $donutFlavor',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              'Precio: \$$donutPrice',
              style: const TextStyle(fontSize: 20, color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Descripción simple
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Una deliciosa dona glaseada con un toque de sabor que te encantará. Perfecta para cualquier momento del día.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}