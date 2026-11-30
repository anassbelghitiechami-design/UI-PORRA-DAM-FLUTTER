import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/partido.dart';

final partidosJugadosProvider = Provider<List<Partido>>((ref) {
  return const [
    Partido(
      id: 1,
      jornada: 1,
      local: 'Leones de Arena',
      visitante: 'Halcones del Sur',
      golesLocal: 2,
      golesVisitante: 1,
    ),
    Partido(
      id: 2,
      jornada: 1,
      local: 'Tigres Azules',
      visitante: 'Lobos del Norte',
      golesLocal: 0,
      golesVisitante: 0,
    ),
    Partido(
      id: 3,
      jornada: 1,
      local: 'Águilas Doradas',
      visitante: 'Toros Bravos',
      golesLocal: 1,
      golesVisitante: 3,
    ),
    Partido(
      id: 4,
      jornada: 1,
      local: 'Delfines del Mar',
      visitante: 'Osos Pardos',
      golesLocal: 2,
      golesVisitante: 2,
    ),
  ];
});
