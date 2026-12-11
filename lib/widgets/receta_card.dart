
import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import '../screens/detalle_screen.dart';

class RecetaCard extends StatelessWidget {
  final Receta receta;

  const RecetaCard({
    super.key,
    required this.receta,
  });

  Widget imagenAlternativa() {
    return Container(
      width: 80,
      height: 80,
      color: const Color(0xFFE0EDE4),
      child: const Icon(
        Icons.restaurant,
        color: Color(0xFF285943),
        size: 35,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imagen = receta.imagen;

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetalleScreen(
        receta: receta,
      ),
    ),
  );
},
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: imagen != null && imagen.isNotEmpty
              ? Image.network(
                  imagen,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return imagenAlternativa();
                  },
                )
              : imagenAlternativa(),
        ),
        title: Text(
          receta.nombre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${receta.categoria} · '
          '${receta.origen ?? "Origen desconocido"}',
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
