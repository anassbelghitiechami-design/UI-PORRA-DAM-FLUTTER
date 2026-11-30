import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../clasificacion/providers/puntos_provider.dart';
import '../../clasificacion/puntuacion.dart';
import '../../jornada/providers/partidos_jugados_provider.dart';
import '../../jornada/providers/pronosticos_provider.dart';

class VistaResultados extends ConsumerWidget {
  const VistaResultados({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partidos = ref.watch(partidosJugadosProvider);
    final pronosticos = ref.watch(pronosticosProvider);
    final total = ref.watch(puntosTotalesProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Resultados',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              Text(
                '$total puntos',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: partidos.length,
            itemBuilder: (context, i) {
              final partido = partidos[i];
              final p = pronosticos[partido.id];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text('${partido.local} - ${partido.visitante}'),
                  subtitle: Text(
                    p == null
                        ? 'Oficial: ${partido.golesLocal} - ${partido.golesVisitante} · Sin pronóstico'
                        : 'Oficial: ${partido.golesLocal} - ${partido.golesVisitante} · Tu porra: ${p.local} - ${p.visitante}',
                  ),
                  trailing: Text(
                    p == null ? '0' : '+${puntosDe(p, partido)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
