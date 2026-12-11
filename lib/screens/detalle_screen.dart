
import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import '../services/favoritos_service.dart';

class DetalleScreen extends StatefulWidget {
  final Receta receta;

  const DetalleScreen({
    super.key,
    required this.receta,
  });

  @override
  State<DetalleScreen> createState() =>
      _DetalleScreenState();
}

class _DetalleScreenState extends State<DetalleScreen> {
  final servicio = FavoritosService();

  Receta get receta => widget.receta;

  bool? favorito;
  bool ocupado = true;

  @override
  void initState() {
    super.initState();
    cargarFavorito();
  }

  Future<void> cargarFavorito() async {
    setState(() => ocupado = true);

    try {
      final resultado = await servicio.esFavorito(receta.id);

      if (!mounted) return;
      setState(() => favorito = resultado);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo consultar favoritos'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => ocupado = false);
      }
    }
  }

  Future<void> cambiarFavorito() async {
    setState(() => ocupado = true);

    try {
      final nuevoEstado = favorito != true;

      if (nuevoEstado) {
        await servicio.agregarFavorito(receta.id);
      } else {
        await servicio.eliminarFavorito(receta.id);
      }

      if (!mounted) return;

      setState(() => favorito = nuevoEstado);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            nuevoEstado
                ? 'Receta guardada en favoritos'
                : 'Receta eliminada de favoritos',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo actualizar favoritos'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => ocupado = false);
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    final imagen = receta.imagen;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de receta'),
        backgroundColor: const Color(0xFF285943),
        foregroundColor: Colors.white,

actions: [
  IconButton(
    tooltip: 'Guardar o eliminar favorito',
    icon: Icon(
      favorito == true
          ? Icons.favorite
          : Icons.favorite_border,
      color: favorito == true
          ? Colors.redAccent
          : Colors.white,
      size: 28,
    ),
    onPressed: ocupado
        ? null
        : favorito == null
            ? cargarFavorito
            : cambiarFavorito,
  ),
  const SizedBox(width: 12),
],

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
