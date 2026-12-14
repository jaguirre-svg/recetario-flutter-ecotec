import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/receta.dart';

class RecetaService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Receta>> buscarRecetas([String consulta = '']) async {
    final uri = Uri.parse(
      '$_baseUrl/search.php?s=${Uri.encodeComponent(consulta)}',
    );
    final respuesta = await http.get(uri).timeout(const Duration(seconds: 12));

    if (respuesta.statusCode != 200) {
      throw Exception('Error del servidor (${respuesta.statusCode})');
    }

    final Map<String, dynamic> datos = json.decode(respuesta.body);
    final List<dynamic>? meals = datos['meals'] as List<dynamic>?;

    if (meals == null) {
      return [];
    }

    return meals
        .map((item) => Receta.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
