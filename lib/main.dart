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

  static const Color _azulMarino = Color(0xFF0D2149);
  static const Color _azulMarinoProfundo = Color(0xFF08142C);
  static const Color _dorado = Color(0xFFD4AF37);
  static const Color _doradoClaro = Color(0xFFF3E5AB);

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
        colorScheme: const ColorScheme.light(
          primary: _azulMarino,
          onPrimary: Colors.white,
          secondary: _dorado,
          onSecondary: _azulMarinoProfundo,
          surface: Color(0xFFF6F8FC),
          onSurface: _azulMarinoProfundo,
          surfaceContainerHighest: Color(0xFFE3E9F4),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _azulMarino,
          foregroundColor: _dorado,
          iconTheme: IconThemeData(color: _dorado),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: _dorado,
            foregroundColor: _azulMarinoProfundo,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: _dorado,
          onPrimary: _azulMarinoProfundo,
          secondary: _doradoClaro,
          onSecondary: _azulMarinoProfundo,
          surface: _azulMarinoProfundo,
          onSurface: Colors.white,
          surfaceContainerHighest: Color(0xFF132A56),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _azulMarino,
          foregroundColor: _dorado,
          iconTheme: IconThemeData(color: _dorado),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: _dorado,
            foregroundColor: _azulMarinoProfundo,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: InicioScreen(
        esTemaOscuro: _esTemaOscuro,
        alCambiarTema: _cambiarTema,
      ),
    );
  }
}
