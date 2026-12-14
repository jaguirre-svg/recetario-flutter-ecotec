class Receta {
  final String id;
  final String nombre;
  final String categoria;
  final String area;
  final String instrucciones;
  final String imagenUrl;
  final List<String> ingredientes;

  const Receta({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.area,
    required this.instrucciones,
    required this.imagenUrl,
    required this.ingredientes,
  });

  factory Receta.fromJson(Map<String, dynamic> json) {
    final List<String> listaIngredientes = [];
    for (int i = 1; i <= 20; i++) {
      final ingrediente = json['strIngredient$i']?.toString().trim() ?? '';
      final medida = json['strMeasure$i']?.toString().trim() ?? '';
      if (ingrediente.isNotEmpty) {
        listaIngredientes.add(
          medida.isNotEmpty ? '$ingrediente ($medida)' : ingrediente,
        );
      }
    }

    return Receta(
      id: json['idMeal']?.toString() ?? '',
      nombre: json['strMeal']?.toString() ?? 'Receta sin nombre',
      categoria: json['strCategory']?.toString() ?? 'General',
      area: json['strArea']?.toString() ?? 'Internacional',
      instrucciones: json['strInstructions']?.toString() ?? '',
      imagenUrl: json['strMealThumb']?.toString() ?? '',
      ingredientes: listaIngredientes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': nombre,
      'strCategory': categoria,
      'strArea': area,
      'strInstructions': instrucciones,
      'strMealThumb': imagenUrl,
      'ingredientesGuardados': ingredientes,
    };
  }

  factory Receta.fromLocalJson(Map<String, dynamic> json) {
    final rawList = json['ingredientesGuardados'] as List<dynamic>? ?? [];
    return Receta(
      id: json['idMeal']?.toString() ?? '',
      nombre: json['strMeal']?.toString() ?? 'Receta sin nombre',
      categoria: json['strCategory']?.toString() ?? 'General',
      area: json['strArea']?.toString() ?? 'Internacional',
      instrucciones: json['strInstructions']?.toString() ?? '',
      imagenUrl: json['strMealThumb']?.toString() ?? '',
      ingredientes: rawList.map((e) => e.toString()).toList(),
    );
  }
}
