import 'package:flutter/material.dart';

class BuscadorRecetasForm extends StatefulWidget {
  final ValueChanged<String> alBuscar;
  final VoidCallback alLimpiar;

  const BuscadorRecetasForm({
    super.key,
    required this.alBuscar,
    required this.alLimpiar,
  });

  @override
  State<BuscadorRecetasForm> createState() => _BuscadorRecetasFormState();
}

class _BuscadorRecetasFormState extends State<BuscadorRecetasForm> {
  final _formKey = GlobalKey<FormState>();
  final _controlador = TextEditingController();

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  void _enviarFormulario() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      widget.alBuscar(_controlador.text.trim());
    }
  }

  void _limpiarBusqueda() {
    _controlador.clear();
    _formKey.currentState?.reset();
    widget.alLimpiar();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: Form(
        key: _formKey,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFormField(
                controller: _controlador,
                decoration: InputDecoration(
                  labelText: 'Buscar receta (ej. chicken, pasta)',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    tooltip: 'Restablecer lista',
                    icon: const Icon(Icons.clear),
                    onPressed: _limpiarBusqueda,
                  ),
                  border: const OutlineInputBorder(),
                ),
                validator: (valor) {
                  final texto = valor?.trim() ?? '';
                  if (texto.length < 3) {
                    return 'Ingresa al menos 3 caracteres';
                  }
                  final soloLetras = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$');
                  if (!soloLetras.hasMatch(texto)) {
                    return 'Usa solo letras, sin números ni símbolos';
                  }
                  return null;
                },
                onFieldSubmitted: (_) => _enviarFormulario(),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 56,
              child: FilledButton(
                onPressed: _enviarFormulario,
                child: const Text('Buscar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
