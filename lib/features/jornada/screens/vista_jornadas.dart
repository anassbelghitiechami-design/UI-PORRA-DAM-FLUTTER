import 'package:flutter/material.dart';

import '../data/partidos_local.dart';
import '../models/partido.dart';
import '../widgets/tarjeta_partido.dart';

class VistaJornadas extends StatefulWidget {
  const VistaJornadas({super.key});

  @override
  State<VistaJornadas> createState() => _VistaJornadasState();
}

class _VistaJornadasState extends State<VistaJornadas> {
  late final Future<List<Partido>> _futuro = cargarPartidos();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Partido>>(
      future: _futuro,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final partidos = snapshot.data!;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 12,
                children: [
                  Text(
                    'Jornada 1',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const Text('Tu porra para esta jornada'),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: partidos.length,
                itemBuilder: (context, i) {
                  return TarjetaPartido(partido: partidos[i]);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
