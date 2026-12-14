import 'package:flutter/material.dart';

import '../models/receta.dart';
import '../services/receta_service.dart';
import '../widgets/buscador_recetas_form.dart';
import '../widgets/estado_vista.dart';
import '../widgets/receta_card.dart';
import 'detalle_screen.dart';
import 'favoritos_screen.dart';

class InicioScreen extends StatefulWidget {
  final bool esTemaOscuro;
  final ValueChanged<bool> alCambiarTema;

  const InicioScreen({
    super.key,
    required this.esTemaOscuro,
    required this.alCambiarTema,
  });

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final _recetaService = RecetaService();
  List<Receta> _recetas = [];
  bool _cargando = true;
  String? _error;
  String _ultimaConsulta = '';

  @override
  void initState() {
    super.initState();
    _cargarRecetas();
  }

  Future<void> _cargarRecetas([String consulta = '']) async {
    setState(() {
      _cargando = true;
      _error = null;
      _ultimaConsulta = consulta;
    });

    try {
      final resultados = await _recetaService.buscarRecetas(consulta);
      if (mounted) {
        setState(() {
          _recetas = resultados;
          _cargando = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = 'No se pudieron cargar las recetas. Verifica tu conexión.';
          _cargando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recetario Ecotec'),
        actions: [
          Icon(widget.esTemaOscuro ? Icons.dark_mode : Icons.light_mode),
          Switch(value: widget.esTemaOscuro, onChanged: widget.alCambiarTema),
          IconButton(
            tooltip: 'Ver favoritos',
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritosScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          BuscadorRecetasForm(
            alBuscar: (texto) => _cargarRecetas(texto),
            alLimpiar: () => _cargarRecetas(''),
          ),
          Expanded(child: _construirContenido()),
        ],
      ),
    );
  }

  Widget _construirContenido() {
    if (_cargando) {
      return const VistaCargando();
    }
    if (_error != null) {
      return VistaError(
        mensaje: _error!,
        alReintentar: () => _cargarRecetas(_ultimaConsulta),
      );
    }
    if (_recetas.isEmpty) {
      return const VistaVacia(
        mensaje: 'No se encontraron recetas con ese término.',
      );
    }
    return ListView.builder(
      itemCount: _recetas.length,
      itemBuilder: (context, index) {
        final receta = _recetas[index];
        return RecetaCard(
          receta: receta,
          alTocar: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetalleScreen(receta: receta)),
            );
          },
        );
      },
    );
  }
}
