
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cocina Fácil SP'),
        backgroundColor: const Color(0xFF285943),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.restaurant_menu,
              size: 90,
              color: Color(0xFF285943),
            ),
            SizedBox(height: 20),
            Text(
              '¿Qué cocinamos hoy?',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text('Descubre nuevas recetas y sabores'),
          ],
        ),
      ),
    );
  }
}
