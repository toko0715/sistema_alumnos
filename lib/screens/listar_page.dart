import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/models/alumno.dart';

class ListarPage extends StatelessWidget {
  final List<Alumno> alumnos;

  const ListarPage({super.key, required this.alumnos});

  @override
  Widget build(BuildContext context) {
    final colors = [
      C.accent,
      C.accent2,
      const Color(0xFFFFB347),
      const Color(0xFFFF6B9D),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text('Alumnos  (${alumnos.length})'),
      ),
      body: alumnos.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.group_off_rounded,
                    size: 64,
                    color: C.muted.withOpacity(0.3),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Sin alumnos registrados',
                    style: TextStyle(color: C.muted, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Regresa y registra el primero',
                    style: TextStyle(color: C.muted, fontSize: 12),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: alumnos.length,
              itemBuilder: (ctx, i) {
                final a = alumnos[i];
                final c = colors[i % colors.length];
                final fecha =
                    '${a.fecha.day.toString().padLeft(2, '0')}/'
                    '${a.fecha.month.toString().padLeft(2, '0')}/${a.fecha.year}';
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: C.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: c.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: c.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            a.nombre[0].toUpperCase(),
                            style: TextStyle(
                              color: c,
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${a.nombre} ${a.apellido}',
                              style: const TextStyle(
                                color: C.text,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'Nac. $fecha',
                              style: const TextStyle(
                                color: C.muted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: c.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '#${i + 1}',
                          style: TextStyle(
                            color: c,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
