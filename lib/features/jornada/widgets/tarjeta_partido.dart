import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/partido.dart';
import '../models/pronostico.dart';
import '../providers/pronosticos_provider.dart';
import 'marcador_selector.dart';

class TarjetaPartido extends ConsumerWidget {
  const TarjetaPartido({super.key, required this.partido});

  final Partido partido;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(pronosticosProvider)[partido.id];
    final local = p == null ? 0 : p.local;
    final visitante = p == null ? 0 : p.visitante;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 12,
              children: [
                const Icon(Icons.sports_soccer),
                Expanded(child: Text(partido.local)),
                MarcadorSelector(
                  valor: local,
                  onChanged: (nuevo) => ref.read(pronosticosProvider.notifier).guardar(
                        Pronostico(
                          partidoId: partido.id,
                          local: nuevo,
                          visitante: visitante,
                        ),
                      ),
                ),
              ],
            ),
            Row(
              spacing: 12,
              children: [
                const Icon(Icons.sports_soccer),
                Expanded(child: Text(partido.visitante)),
                MarcadorSelector(
                  valor: visitante,
                  onChanged: (nuevo) => ref.read(pronosticosProvider.notifier).guardar(
                        Pronostico(
                          partidoId: partido.id,
                          local: local,
                          visitante: nuevo,
                        ),
                      ),
                ),
              ],
            ),
            Text(
              p == null ? 'Sin pronóstico' : 'Tu pronóstico: ${p.local} - ${p.visitante}',
            ),
          ],
        ),
      ),
    );
  }
}
