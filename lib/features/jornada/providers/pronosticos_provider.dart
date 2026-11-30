import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/pronostico.dart';

class PronosticosNotifier extends Notifier<Map<int, Pronostico>> {
  @override
  Map<int, Pronostico> build() => {};

  void guardar(Pronostico p) {
    state = {...state, p.partidoId: p};
  }

  void borrar(int partidoId) {
    state = {...state}..remove(partidoId);
  }
}

final pronosticosProvider =
    NotifierProvider<PronosticosNotifier, Map<int, Pronostico>>(
  PronosticosNotifier.new,
);
