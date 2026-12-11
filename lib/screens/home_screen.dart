
import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import '../widgets/receta_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const recetas = [
    Receta(
      id: '1',
      nombre: 'Ensalada mediterránea',
      categoria: 'Comida saludable',
    ),
    Receta(
      id: '2',
      nombre: 'Pasta italiana',
      categoria: 'Comida internacional',
    ),
    Receta(
      id: '3',
      nombre: 'Pollo al horno',
      categoria: 'Plato principal',
    ),
    Receta(
      id: '4',
      nombre: 'Torta de chocolate',
      categoria: 'Postres',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cocina Fácil SP'),
        backgroundColor: const Color(0xFF285943),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '¿Qué cocinamos hoy?',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Descubre nuevas recetas y sabores',
                ),
                const SizedBox(height: 20),
                const Text(
                  'Recetas populares',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.builder(
                    itemCount: recetas.length,
                    itemBuilder: (context, index) {
                      return RecetaCard(
                        receta: recetas[index],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
