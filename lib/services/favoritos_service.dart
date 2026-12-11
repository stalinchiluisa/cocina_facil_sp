
import 'package:shared_preferences/shared_preferences.dart';

class FavoritosService {
  final preferencias = SharedPreferencesAsync();

  static const String clave = 'recetas_favoritas';

  Future<List<String>> obtenerFavoritos() async {
    return await preferencias.getStringList(clave) ?? [];
  }

  Future<bool> esFavorito(String id) async {
    final favoritos = await obtenerFavoritos();
    return favoritos.contains(id);
  }

  Future<void> agregarFavorito(String id) async {
    final favoritos = await obtenerFavoritos();

    if (!favoritos.contains(id)) {
      favoritos.add(id);
      await preferencias.setStringList(clave, favoritos);
    }
  }

  Future<void> eliminarFavorito(String id) async {
    final favoritos = await obtenerFavoritos();

    favoritos.remove(id);

    await preferencias.setStringList(clave, favoritos);
  }
}
