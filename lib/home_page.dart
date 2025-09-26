// lib/home_page.dart
import 'package:flutter/material.dart';
import 'package:donuuas/donut_tab.dart';
import 'package:donuuas/cart_page.dart';
import 'package:donuuas/drink_tab.dart'; // Importa la nueva pestaña

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Los íconos para la barra de navegación
  final List<IconData> _tabIcons = [
    Icons.donut_large,
    Icons.local_cafe, // Cambié el segundo ícono para representar las bebidas
    Icons.local_pizza,
    Icons.fastfood,
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabIcons.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 24.0),
            child: IconButton(
              icon: Icon(Icons.menu, color: Colors.grey[800], size: 36),
              onPressed: () {
                // Abre el menú
              },
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: IconButton(
                icon: Icon(Icons.shopping_cart, color: Colors.grey[800], size: 36),
                onPressed: () {
                  // Navega a la página del carrito
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartPage()),
                  );
                },
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            // Texto "I wa"
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36.0, vertical: 12),
              child: Row(
                children: [
                  const Text('I want to ', style: TextStyle(fontSize: 24)),
                  Text('EAT', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.deepPurple[800])),
                ],
              ),
            ),

            // Pestañas de categorías
            TabBar(
              tabs: _tabIcons.map((icon) {
                return Tab(icon: Icon(icon, color: Colors.deepPurple, size: 30));
              }).toList(),
            ),

            // Contenido de las pestañas
            Expanded(
              child: TabBarView(
                children: [
                  DonutTab(),
                  DrinkTab(), // Aquí se inserta la nueva pestaña de bebidas
                  // Aquí irían las otras pestañas (pizzas, hamburguesas, etc.)
                  Container(color: Colors.white),
                  Container(color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}