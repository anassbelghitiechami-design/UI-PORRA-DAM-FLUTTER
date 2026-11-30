import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../bienvenida/providers/alias_provider.dart';
import '../../clasificacion/providers/puntos_provider.dart';
import '../../jornada/providers/pronosticos_provider.dart';

class VistaPerfil extends ConsumerWidget {
  const VistaPerfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alias = ref.watch(aliasProvider);
    final puntos = ref.watch(puntosTotalesProvider);
    final pronosticos = ref.watch(pronosticosProvider);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 12,
        children: [
          const Icon(Icons.account_circle, size: 96),
          Text(alias, style: Theme.of(context).textTheme.headlineSmall),
          Text('Puntos: $puntos'),
          Text('Tus pronósticos: ${pronosticos.length}'),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => context.push('/equipos'),
              child: const Text('Ver equipos'),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ref.read(aliasProvider.notifier).cambiar('');
                context.go('/bienvenida');
              },
              child: const Text('Salir de la porra'),
            ),
          ),
        ],
      ),
    );
  }
}
