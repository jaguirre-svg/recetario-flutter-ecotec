import 'package:flutter/material.dart';

import '../models/receta.dart';
import '../services/preferencias_service.dart';
import '../widgets/estado_vista.dart';
import '../widgets/receta_card.dart';
import 'detalle_screen.dart';

class FavoritosScreen extends StatefulWidget {
  const FavoritosScreen({super.key});

  @override
  State<FavoritosScreen> createState() => _FavoritosScreenState();
}

class _FavoritosScreenState extends State<FavoritosScreen> {
  final _prefsService = PreferenciasService();
  List<Receta> _favoritos = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarFavoritos();
  }

  Future<void> _cargarFavoritos() async {
    setState(() => _cargando = true);
    final lista = await _prefsService.obtenerFavoritos();
    if (mounted) {
      setState(() {
        _favoritos = lista;
        _cargando = false;
      });
    }
  }

  Future<void> _eliminarFavorito(Receta receta) async {
    await _prefsService.alternarFavorito(receta);
    await _cargarFavoritos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recetas Favoritas')),
      body: _cargando
          ? const VistaCargando()
          : _favoritos.isEmpty
          ? const VistaVacia(
              icono: Icons.favorite_border,
              mensaje: 'Aún no tienes recetas guardadas en favoritos.',
            )
          : ListView.builder(
              itemCount: _favoritos.length,
              itemBuilder: (context, index) {
                final receta = _favoritos[index];
                return RecetaCard(
                  receta: receta,
                  alTocar: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetalleScreen(receta: receta),
                      ),
                    );
                    _cargarFavoritos();
                  },
                  accionExtra: IconButton(
                    tooltip: 'Eliminar de favoritos',
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _eliminarFavorito(receta),
                  ),
                );
              },
            ),
    );
  }
}
