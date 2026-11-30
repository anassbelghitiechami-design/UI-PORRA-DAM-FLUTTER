import 'package:flutter/material.dart';

import '../data/equipos_local.dart';
import '../models/equipo.dart';

class ListaEquipos extends StatefulWidget {
  const ListaEquipos({super.key});

  @override
  State<ListaEquipos> createState() => _ListaEquiposState();
}

class _ListaEquiposState extends State<ListaEquipos> {
  late final Future<List<Equipo>> _futuro = cargarEquipos();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Equipos')),
      body: FutureBuilder<List<Equipo>>(
        future: _futuro,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final equipos = snapshot.data!;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text('${equipos.length} equipos'),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: equipos.length,
                  separatorBuilder: (context, i) => const Divider(),
                  itemBuilder: (context, i) {
                    final e = equipos[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Color(e.color),
                        child: Text(e.iniciales),
                      ),
                      title: Text(e.nombre),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
