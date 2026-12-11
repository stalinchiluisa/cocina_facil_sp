
class Receta {
  final String id;
  final String nombre;
  final String categoria;
  final String? imagen;
  final String? origen;
  final String? instrucciones;
  final List<String> ingredientes;

  const Receta({
    required this.id,
    required this.nombre,
    required this.categoria,
    this.imagen,
    this.origen,
    this.instrucciones,
    this.ingredientes = const [],
  });

  factory Receta.fromJson(Map<String, dynamic> json) {
    final ingredientes = <String>[];

    for (int i = 1; i <= 20; i++) {
      final ingrediente =
          json['strIngredient$i']?.toString().trim();

      final cantidad =
          json['strMeasure$i']?.toString().trim() ?? '';

      if (ingrediente != null && ingrediente.isNotEmpty) {
        ingredientes.add(
          '$cantidad $ingrediente'.trim(),
        );
      }
    }

    return Receta(
      id: json['idMeal'] as String,
      nombre: json['strMeal'] as String,
      categoria: json['strCategory'] as String? ??
          'Sin categoría',
      imagen: json['strMealThumb'] as String?,
      origen: json['strArea'] as String?,
      instrucciones: json['strInstructions'] as String?,
      ingredientes: ingredientes,
    );
  }
}
