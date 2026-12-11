
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/receta.dart';

class RecetaService {
  Future<List<Receta>> obtenerRecetas({
    String busqueda = 'chicken',
  }) async {
    final url = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/1/search.php',
      {'s': busqueda},
    );

    final respuesta = await http
        .get(url)
        .timeout(const Duration(seconds: 20));

    if (respuesta.statusCode != 200) {
      throw Exception('Error al obtener las recetas');
    }

    final datos = jsonDecode(
      utf8.decode(respuesta.bodyBytes),
    ) as Map<String, dynamic>;

    final comidas = datos['meals'] as List?;

    if (comidas == null) {
      return [];
    }

    return comidas.map((elemento) {
      return Receta.fromJson(
        elemento as Map<String, dynamic>,
      );
    }).toList();
  }

Future<Receta> obtenerPorId(String id) async {
  final url = Uri.https(
    'www.themealdb.com',
    '/api/json/v1/1/lookup.php',
    {'i': id},
  );

  final respuesta = await http
      .get(url)
      .timeout(const Duration(seconds: 20));

  if (respuesta.statusCode != 200) {
    throw Exception('Error al consultar la receta');
  }

  final datos = jsonDecode(
    utf8.decode(respuesta.bodyBytes),
  ) as Map<String, dynamic>;

  final comidas = datos['meals'] as List?;

  if (comidas == null || comidas.isEmpty) {
    throw Exception('Receta no disponible');
  }

  return Receta.fromJson(
    comidas.first as Map<String, dynamic>,
  );
}

}
