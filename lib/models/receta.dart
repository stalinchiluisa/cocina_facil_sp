
class Receta {
  final String id;
  final String nombre;
  final String categoria;
  final String? imagen;

  const Receta({
    required this.id,
    required this.nombre,
    required this.categoria,
    this.imagen,
  });
}
