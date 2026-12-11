
class Receta {
  final String id;
  final String nombre;
  final String categoria;
  final String? imagen;
  final String? origen;
  final String? instrucciones;

  const Receta({
    required this.id,
    required this.nombre,
    required this.categoria,
    this.imagen,
    this.origen,
    this.instrucciones,
  });

  factory Receta.fromJson(Map<String, dynamic> json) {
    return Receta(
      id: json['idMeal'] as String,
      nombre: json['strMeal'] as String,
      categoria: json['strCategory'] as String? ??
          'Sin categoría',
      imagen: json['strMealThumb'] as String?,
      origen: json['strArea'] as String?,
      instrucciones: json['strInstructions'] as String?,
    );
  }
}
