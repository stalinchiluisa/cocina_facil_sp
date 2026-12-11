
import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';

class RecetaCard extends StatelessWidget {
  final Receta receta;

  const RecetaCard({
    super.key,
    required this.receta,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFE0EDE4),
          child: Icon(
            Icons.restaurant,
            color: Color(0xFF285943),
          ),
        ),
        title: Text(
          receta.nombre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(receta.categoria),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
