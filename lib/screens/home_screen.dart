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
  final formularioKey = GlobalKey<FormState>();
  final buscador = TextEditingController();

  late Future<List<Receta>> recetas;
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
      recetas = servicio.obtenerRecetas(busqueda: ultimaBusqueda);
    });
  }

  void reintentar() {
    setState(() {
      recetas = servicio.obtenerRecetas(busqueda: ultimaBusqueda);
    });
  }

  @override
  void dispose() {
    buscador.dispose();
    super.dispose();
  }

  // Encabezado principal
  Widget encabezado() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF183E30), Color(0xFF397D55)],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DESCUBRE NUEVOS SABORES',
                  style: TextStyle(
                    color: Color(0xFFB9DFC5),
                    fontSize: 11,
                    letterSpacing: 1.5,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '¿Qué cocinamos hoy?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Encuentra inspiración para tu próxima comida.',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.restaurant_menu, size: 55, color: Color(0xFFB9DFC5)),
        ],
      ),
    );
  }

  // Formulario de búsqueda con dos validaciones
  Widget formularioBusqueda() {
    return Form(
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
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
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
    );
  }

  // Botones de búsqueda rápida
  Widget categorias() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final categoria in {
          'Pollo': 'chicken',
          'Pasta': 'pasta',
          'Pizza': 'pizza',
          'Carne': 'beef',
          'Postres': 'cake',
          'Ensaladas': 'salad',
        }.entries)
          ActionChip(
            label: Text(categoria.key),
            onPressed: () {
              buscador.text = categoria.value;
              buscarRecetas();
            },
          ),
      ],
    );
  }

  // Interruptor del modo oscuro
  Future<void> cambiarTema(bool valor) async {
    try {
      await widget.onCambiarTema(valor);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo guardar el tema')),
      );
    }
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
          const Icon(Icons.dark_mode, color: Colors.white),
          Switch(
            value: widget.modoOscuro,
            onChanged: widget.guardandoTema ? null : cambiarTema,
          ),
          IconButton(
            tooltip: 'Mis recetas favoritas',
            icon: const Icon(Icons.favorite, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritosScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: FutureBuilder<List<Receta>>(
            future: recetas,
            builder: (context, snapshot) {
              final lista = snapshot.data ?? [];
              final cargando =
                  snapshot.connectionState == ConnectionState.waiting;
              final mostrarEstado =
                  cargando || snapshot.hasError || lista.isEmpty;

              return ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: mostrarEstado ? 2 : lista.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        encabezado(),
                        const SizedBox(height: 20),
                        formularioBusqueda(),
                        const SizedBox(height: 20),
                        const Text(
                          'Explora tus sabores favoritos',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        categorias(),
                        const SizedBox(height: 20),
                        const Text(
                          'Recetas del mundo',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    );
                  }

                  if (cargando) {
                    return const Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (snapshot.hasError) {
                    return Column(
                      children: [
                        const Icon(Icons.wifi_off, size: 60),
                        const Text('No se pudieron cargar las recetas'),
                        ElevatedButton(
                          onPressed: reintentar,
                          child: const Text('Reintentar'),
                        ),
                      ],
                    );
                  }
                  if (lista.isEmpty) {
                    return const Center(
                      child: Text('No se encontraron recetas'),
                    );
                  }

                  return RecetaCard(receta: lista[index - 1]);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
