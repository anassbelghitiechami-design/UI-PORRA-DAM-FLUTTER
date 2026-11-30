import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldPrincipal extends StatelessWidget {
  const ScaffoldPrincipal({super.key, required this.child});

  final Widget child;

  static const _rutas = [
    '/jornadas', '/resultados', '/clasificacion', '/perfil',
  ];

  @override
  Widget build(BuildContext context) {
    final ruta = GoRouterState.of(context).uri.path;
    final indice = _rutas.indexWhere(ruta.startsWith);
    return Scaffold(
      appBar: AppBar(title: const Text('Porra DAM')),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: indice < 0 ? 0 : indice,
        onDestinationSelected: (i) => context.go(_rutas[i]),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.sports_soccer), label: 'Jornada'),
          NavigationDestination(
              icon: Icon(Icons.fact_check), label: 'Resultados'),
          NavigationDestination(
              icon: Icon(Icons.leaderboard), label: 'Clasificación'),
          NavigationDestination(
              icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
