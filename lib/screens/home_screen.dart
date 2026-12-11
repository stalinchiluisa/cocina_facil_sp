
import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import '../services/receta_service.dart';
import '../widgets/receta_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final RecetaService servicio = RecetaService();

  late Future<List<Receta>> recetas;

  @override
  void initState() {
    super.initState();
    recetas = servicio.obtenerRecetas();
  }

  void reintentar() {
    setState(() {
      recetas = servicio.obtenerRecetas();
    });
  }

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
                  'Recetas del mundo',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: FutureBuilder<List<Receta>>(
                    future: recetas,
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
                              const Icon(
                                Icons.wifi_off,
                                size: 60,
                              ),
                              const SizedBox(height: 15),
                              const Text(
                                'No se pudieron cargar las recetas',
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 15),
                              ElevatedButton(
                                onPressed: reintentar,
                                child: const Text('Reintentar'),
                              ),
                            ],
                          ),
                        );
                      }

                      final lista = snapshot.data ?? [];

                      if (lista.isEmpty) {
                        return const Center(
                          child: Text(
                            'No se encontraron recetas',
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: lista.length,
                        itemBuilder: (context, index) {
                          return RecetaCard(
                            receta: lista[index],
                          );
                        },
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
