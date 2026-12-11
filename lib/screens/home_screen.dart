
import 'package:material_ui/material_ui.dart';
import '../models/receta.dart';
import '../services/receta_service.dart';
import '../widgets/receta_card.dart';
import 'favoritos_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool modoOscuro;
  final bool guardandoTema;
  final Future<void> Function(bool) onCambiarTema;

  const HomeScreen({
    super.key,
    required this.modoOscuro,
    required this.guardandoTema,
    required this.onCambiarTema,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final RecetaService servicio = RecetaService();

  late Future<List<Receta>> recetas;
  final formularioKey = GlobalKey<FormState>();
final buscador = TextEditingController();

String ultimaBusqueda = 'chicken';

  @override
  void initState() {
    super.initState();
    recetas = servicio.obtenerRecetas();
  }

  
void buscarRecetas() {
  if (formularioKey.currentState?.validate() != true) {
    return;
  }

  setState(() {
    ultimaBusqueda = buscador.text.trim();

    recetas = servicio.obtenerRecetas(
      busqueda: ultimaBusqueda,
    );
  });
}

void reintentar() {
  setState(() {
    recetas = servicio.obtenerRecetas(
      busqueda: ultimaBusqueda,
    );
  });
}

@override
void dispose() {
  buscador.dispose();
  super.dispose();
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cocina Fácil SP'),
        backgroundColor: const Color(0xFF285943),
        foregroundColor: Colors.white,
        centerTitle: true,

actions: [

const Icon(
  Icons.dark_mode,
  color: Colors.white,
),

Tooltip(
  message: 'Activar o desactivar modo oscuro',
  child: Switch(
    value: widget.modoOscuro,
    onChanged: widget.guardandoTema
        ? null
        : (valor) async {
            try {
              await widget.onCambiarTema(valor);
            } catch (e) {
              if (!mounted) return;

              ScaffoldMessenger.of(this.context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    'No se pudo guardar el tema',
                  ),
                ),
              );
            }
          },
  ),
),

const SizedBox(width: 8),

  IconButton(
    tooltip: 'Mis recetas favoritas',
    icon: const Icon(
      Icons.favorite,
      color: Colors.white,
    ),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const FavoritosScreen(),
        ),
      );
    },
  ),
  const SizedBox(width: 12),
],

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

Form(
  key: formularioKey,
  child: TextFormField(
    controller: buscador,
    textInputAction: TextInputAction.search,
    decoration: InputDecoration(
      hintText: 'Buscar recetas...',
      helperText: 'Ejemplo: pasta, pizza, beef',
      prefixIcon: const Icon(Icons.search),
      suffixIcon: IconButton(
        icon: const Icon(Icons.arrow_forward),
        onPressed: buscarRecetas,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
    validator: (valor) {
      if (valor == null || valor.trim().isEmpty) {
        return 'Escribe el nombre de una receta';
      }

      if (valor.trim().length < 3) {
        return 'Ingresa al menos 3 caracteres';
      }

      return null;
    },
    onFieldSubmitted: (_) => buscarRecetas(),
  ),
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
