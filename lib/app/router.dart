import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/bienvenida/providers/alias_provider.dart';
import '../features/bienvenida/screens/pantalla_bienvenida.dart';
import '../features/clasificacion/screens/vista_clasificacion.dart';
import '../features/equipos/screens/lista_equipos.dart';
import '../features/jornada/screens/vista_jornadas.dart';
import '../features/perfil/screens/vista_perfil.dart';
import '../features/resultados/screens/vista_resultados.dart';
import 'scaffold_principal.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/jornadas',
    redirect: (context, state) {
      final alias = ref.read(aliasProvider);
      final enBienvenida = state.matchedLocation == '/bienvenida';
      if (alias.isEmpty && !enBienvenida) return '/bienvenida';
      return null;
    },
    routes: [
      GoRoute(
        path: '/bienvenida',
        builder: (c, s) => const PantallaBienvenida(),
      ),
      ShellRoute(
        builder: (context, state, child) => ScaffoldPrincipal(child: child),
        routes: [
          GoRoute(path: '/jornadas', builder: (c, s) => const VistaJornadas()),
          GoRoute(path: '/resultados', builder: (c, s) => const VistaResultados()),
          GoRoute(
            path: '/clasificacion',
            builder: (c, s) => const VistaClasificacion(),
          ),
          GoRoute(path: '/perfil', builder: (c, s) => const VistaPerfil()),
        ],
      ),
      GoRoute(
        path: '/equipos',
        builder: (c, s) => const ListaEquipos(),
      ),
    ],
  );
});
