import 'package:material_ui/material_ui.dart';

import '../models/receta.dart';
import '../screens/detalle_screen.dart';

class RecetaCard extends StatelessWidget {
  final Receta receta;
  final VoidCallback? alRegresar;

  const RecetaCard({super.key, required this.receta, this.alRegresar});

  Widget imagenAlternativa() {
    return Container(
      width: 100,
      height: 100,
      color: const Color(0xFFE0EDE4),
      child: const Icon(Icons.restaurant, color: Color(0xFF285943), size: 35),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imagen = receta.imagen;
    final colores = Theme.of(context).colorScheme;

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetalleScreen(receta: receta),
            ),
          );

          alRegresar?.call();
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: imagen != null && imagen.isNotEmpty
                      ? Image.network(
                          imagen,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return imagenAlternativa();
                          },
                        )
                      : imagenAlternativa(),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      receta.nombre,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(receta.origen ?? 'Origen desconocido'),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: colores.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        receta.categoria,
                        style: TextStyle(
                          fontSize: 12,
                          color: colores.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colores.primary),
            ],
          ),
        ),
      ),
    );
  }
}
