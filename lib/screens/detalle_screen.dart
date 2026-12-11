
import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';

class DetalleScreen extends StatelessWidget {
  final Receta receta;

  const DetalleScreen({
    super.key,
    required this.receta,
  });

  @override
  Widget build(BuildContext context) {
    final imagen = receta.imagen;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de receta'),
        backgroundColor: const Color(0xFF285943),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 750),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (imagen != null && imagen.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      imagen,
                      width: double.infinity,
                      height: 280,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          height: 150,
                          child: Center(
                            child: Icon(
                              Icons.restaurant,
                              size: 80,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                const SizedBox(height: 20),

                Text(
                  receta.nombre,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  '${receta.categoria} · '
                  '${receta.origen ?? "Origen desconocido"}',
                ),

                const Divider(height: 35),

                const Text(
                  'Ingredientes',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                if (receta.ingredientes.isEmpty)
                  const Text('Ingredientes no disponibles'),

                ...receta.ingredientes.map(
                  (ingrediente) => ListTile(
                    leading: const Icon(
                      Icons.check_circle_outline,
                      color: Color(0xFF285943),
                    ),
                    title: Text(ingrediente),
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),

                const Divider(height: 35),

                const Text(
                  'Preparación',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  receta.instrucciones ??
                      'Preparación no disponible',
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
