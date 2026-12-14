import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/receta.dart';

class PreferenciasService {
  static const String _keyFavoritos = 'recetas_favoritas';
  static const String _keyTemaOscuro = 'tema_oscuro_activo';

  Future<bool> obtenerTemaOscuro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyTemaOscuro) ?? false;
  }

  Future<void> guardarTemaOscuro(bool esOscuro) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyTemaOscuro, esOscuro);
  }

  Future<List<Receta>> obtenerFavoritos() async {
    final prefs = await SharedPreferences.getInstance();
    final listaJson = prefs.getStringList(_keyFavoritos) ?? [];
    return listaJson
        .map(
          (str) =>
              Receta.fromLocalJson(json.decode(str) as Map<String, dynamic>),
        )
        .toList();
  }

  Future<void> alternarFavorito(Receta receta) async {
    final prefs = await SharedPreferences.getInstance();
    final actuales = await obtenerFavoritos();
    final existe = actuales.any((item) => item.id == receta.id);

    if (existe) {
      actuales.removeWhere((item) => item.id == receta.id);
    } else {
      actuales.add(receta);
    }

    final listaCodificada = actuales
        .map((r) => json.encode(r.toJson()))
        .toList();
    await prefs.setStringList(_keyFavoritos, listaCodificada);
  }

  Future<bool> esFavorito(String idReceta) async {
    final actuales = await obtenerFavoritos();
    return actuales.any((item) => item.id == idReceta);
  }
}
