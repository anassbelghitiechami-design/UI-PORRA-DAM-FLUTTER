import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../bienvenida/providers/alias_provider.dart';
import '../providers/puntos_provider.dart';

class Jugador {
  const Jugador({required this.alias, required this.puntos});

  final String alias;
  final int puntos;
}

class VistaClasificacion extends ConsumerWidget {
  const VistaClasificacion({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alias = ref.watch(aliasProvider);
    final puntos = ref.watch(puntosTotalesProvider);

    final jugadores = [
      const Jugador(alias: 'Lucía', puntos: 18),
      const Jugador(alias: 'Marcos', puntos: 12),
      const Jugador(alias: 'Sara', puntos: 6),
      const Jugador(alias: 'Iván', puntos: 2),
      Jugador(alias: alias, puntos: puntos),
    ];
    jugadores.sort((a, b) => b.puntos.compareTo(a.puntos));

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 12,
            children: [
              Text(
                'Clasificación',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Text('Tus puntos: $puntos'),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: jugadores.length,
            itemBuilder: (context, i) {
              final j = jugadores[i];
              final esTuya = j.alias == alias;
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                color: esTuya ? Colors.teal.shade100 : null,
                child: ListTile(
                  leading: Text(
                    '${i + 1}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  title: Text(j.alias),
                  trailing: Text('${j.puntos} pts'),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
