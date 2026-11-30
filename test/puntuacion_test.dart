import 'package:flutter_test/flutter_test.dart';
import 'package:porra_dam/features/clasificacion/puntuacion.dart';
import 'package:porra_dam/features/jornada/models/partido.dart';
import 'package:porra_dam/features/jornada/models/pronostico.dart';

void main() {
  const resultado = Partido(
    id: 1, jornada: 1, local: 'A', visitante: 'B',
    golesLocal: 2, golesVisitante: 1,
  );

  test('resultado exacto vale 8 puntos', () {
    const p = Pronostico(partidoId: 1, local: 2, visitante: 1);
    expect(puntosDe(p, resultado), 8);
  });

  test('solo acertar el ganador vale 2 puntos', () {
    const p = Pronostico(partidoId: 1, local: 3, visitante: 0);
    expect(puntosDe(p, resultado), 2);
  });
}
