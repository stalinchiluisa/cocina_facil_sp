import 'package:material_ui/material_ui.dart';

import '../models/receta.dart';
import '../services/favoritos_service.dart';
import '../services/receta_service.dart';
import '../widgets/receta_card.dart';

class FavoritosScreen extends StatefulWidget {
  const FavoritosScreen({super.key});

  @override
  State<FavoritosScreen> createState() => _FavoritosScreenState();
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

  Widget encabezado(int cantidad) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF183E30), Color(0xFF397D55)],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          const Icon(Icons.favorite, color: Color(0xFFB9DFC5), size: 48),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tus recetas guardadas',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Disfruta de tus platos favoritos.',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Text(
                  '$cantidad recetas guardadas',
                  style: const TextStyle(
                    color: Color(0xFFB9DFC5),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis recetas favoritas'),
        backgroundColor: const Color(0xFF285943),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Actualizar favoritos',
            icon: const Icon(Icons.refresh),
            onPressed: actualizar,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: FutureBuilder<List<Receta>>(
            future: favoritos,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.wifi_off, size: 60),
                      const SizedBox(height: 15),
                      const Text(
                        'No se pudieron cargar los favoritos',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: actualizar,
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                );
              }

              final lista = snapshot.data ?? [];

              return ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: lista.isEmpty ? 2 : lista.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return encabezado(lista.length);
                  }

                  if (lista.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 80,
                            color: colores.primary,
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Aún no tienes recetas favoritas',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Guarda las recetas que más te gusten',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  return RecetaCard(
                    receta: lista[index - 1],
                    alRegresar: actualizar,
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
