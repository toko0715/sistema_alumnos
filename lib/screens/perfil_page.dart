import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../widgets/glass_card.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final datos = [
      ('Nombre', 'Jheremy', Icons.badge_outlined),
      ('Apellido', 'Delgado', Icons.person_outline_rounded),
      ('Correo', 'jheremy.delgado@escuela.edu', Icons.alternate_email_rounded),
      ('Área', 'Ciencias y Tecnología', Icons.science_outlined),
      ('Ingreso', '2018', Icons.calendar_today_outlined),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Perfil'),
      ),
      body: Stack(
        children: [
          Positioned(
            top: -40,
            right: -40,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [C.accent.withOpacity(0.08), Colors.transparent],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: C.accent.withOpacity(0.1),
                    border: Border.all(color: C.accent.withOpacity(0.5), width: 2),
                  ),
                  child: const Icon(Icons.person_rounded, color: C.accent, size: 44),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Jheremy Delgado',
                  style: TextStyle(
                    color: C.text,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: C.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: C.accent.withOpacity(0.3)),
                  ),
                  child: const Text(
                    'Docente',
                    style: TextStyle(
                      color: C.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Información personal',
                        style: TextStyle(
                          color: C.muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...datos.map(
                        (d) => _DataRow(label: d.$1, value: d.$2, icon: d.$3),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DataRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _DataRow({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(
          children: [
            Icon(icon, color: C.muted, size: 18),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(color: C.muted, fontSize: 11)),
                  Text(
                    value,
                    style: const TextStyle(
                      color: C.text,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
