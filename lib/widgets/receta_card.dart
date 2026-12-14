import 'package:flutter/material.dart';

import '../models/receta.dart';

class RecetaCard extends StatelessWidget {
  final Receta receta;
  final VoidCallback alTocar;
  final Widget? accionExtra;

  const RecetaCard({
    super.key,
    required this.receta,
    required this.alTocar,
    this.accionExtra,
  });

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: alTocar,
        child: Row(
          children: [
            SizedBox(
              width: 96,
              height: 96,
              child: receta.imagenUrl.isNotEmpty
                  ? Image.network(
                      receta.imagenUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: colores.surfaceContainerHighest,
                        child: const Icon(Icons.restaurant, size: 36),
                      ),
                    )
                  : Container(
                      color: colores.surfaceContainerHighest,
                      child: const Icon(Icons.restaurant, size: 36),
                    ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      receta.nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${receta.categoria} • ${receta.area}',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colores.primary),
                    ),
                  ],
                ),
              ),
            ),
            accionExtra ??
                const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Icon(Icons.chevron_right),
                ),
          ],
        ),
      ),
    );
  }
}
