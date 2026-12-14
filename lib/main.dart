import 'package:flutter/material.dart';

import 'screens/inicio_screen.dart';
import 'services/preferencias_service.dart';

void main() {
  runApp(const RecetarioApp());
}

class RecetarioApp extends StatefulWidget {
  const RecetarioApp({super.key});

  @override
  State<RecetarioApp> createState() => _RecetarioAppState();
}

class _RecetarioAppState extends State<RecetarioApp> {
  final _prefsService = PreferenciasService();
  bool _esTemaOscuro = false;

  @override
  void initState() {
    super.initState();
    _cargarPreferenciaTema();
  }

  Future<void> _cargarPreferenciaTema() async {
    final guardado = await _prefsService.obtenerTemaOscuro();
    if (mounted) {
      setState(() => _esTemaOscuro = guardado);
    }
  }

  Future<void> _cambiarTema(bool nuevoValor) async {
    setState(() => _esTemaOscuro = nuevoValor);
    await _prefsService.guardarTemaOscuro(nuevoValor);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recetario Ecotec',
      debugShowCheckedModeBanner: false,
      themeMode: _esTemaOscuro ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.dark,
        ),
      ),
      home: InicioScreen(
        esTemaOscuro: _esTemaOscuro,
        alCambiarTema: _cambiarTema,
      ),
    );
  }
}
