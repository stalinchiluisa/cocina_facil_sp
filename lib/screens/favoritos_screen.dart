
import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import '../services/favoritos_service.dart';
import '../services/receta_service.dart';
import 'detalle_screen.dart';

class FavoritosScreen extends StatefulWidget {
  const FavoritosScreen({super.key});

  @override
  State<FavoritosScreen> createState() =>
      _FavoritosScreenState();
}

class _FavoritosScreenState extends State<FavoritosScreen> {
  final favoritosService = FavoritosService();
  final recetaService = RecetaService();

  late Future<List<Receta>> favoritos;

  @override
  void initState() {
    super.initState();
    favoritos = cargarFavoritos();
  }

  Future<List<Receta>> cargarFavoritos() async {
    final ids = await favoritosService.obtenerFavoritos();

    final recetas = <Receta>[];

    for (final id in ids) {
      final receta = await recetaService.obtenerPorId(id);
      recetas.add(receta);
    }

    return recetas;
  }

  void actualizar() {
    if (!mounted) return;

    setState(() {
      favoritos = cargarFavoritos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis recetas favoritas'),
        backgroundColor: const Color(0xFF285943),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: FutureBuilder<List<Receta>>(
            future: favoritos,
            builder: (context, snapshot) {
              if (snapshot.connectionState ==
                  ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'No se pudieron cargar los favoritos',
                      ),
                      ElevatedButton(
                        onPressed: actualizar,
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                );
              }

              final lista = snapshot.data ?? [];

              if (lista.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: 80,
                        color: Color(0xFF285943),
                      ),
                      SizedBox(height: 20),
                      Text('Aún no tienes recetas favoritas'),
                      SizedBox(height: 8),
                      Text('Guarda las recetas que más te gusten'),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: lista.length,
                itemBuilder: (context, index) {
                  final receta = lista[index];

                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(15),
                      leading: const Icon(
                        Icons.favorite,
                        color: Colors.redAccent,
                      ),
                      title: Text(receta.nombre),
                      subtitle: Text(receta.categoria),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                DetalleScreen(receta: receta),
                          ),
                        );

                        actualizar();
                      },
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
