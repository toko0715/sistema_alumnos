import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/models/alumno.dart';
import '../widgets/glass_card.dart';
import 'faq_page.dart';
import 'listar_page.dart';
import 'login_page.dart';
import 'perfil_page.dart';
import 'registrar_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Alumno> _alumnos = [];

  void _add(Alumno a) => setState(() => _alumnos.add(a));

  @override
  Widget build(BuildContext context) {
    final items = [
      _Item(
        Icons.person_rounded,
        'Perfil',
        C.accent,
        () => _push(const PerfilPage()),
      ),
      _Item(
        Icons.person_add_rounded,
        'Registrar\nAlumno',
        C.accent2,
        () => _push(RegistrarPage(onAdd: _add)),
      ),
      _Item(
        Icons.group_rounded,
        'Listar\nAlumnos',
        const Color(0xFFFFB347),
        () => _push(ListarPage(alumnos: _alumnos)),
      ),
      _Item(
        Icons.quiz_rounded,
        'Preguntas\nFrecuentes',
        const Color(0xFFFF6B9D),
        () => _push(const FaqPage()),
      ),
    ];

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [C.accent2.withOpacity(0.08), Colors.transparent],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 16, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hola, Jheremy 👋',
                              style: TextStyle(color: C.muted, fontSize: 13),
                            ),
                            const Text(
                              'Panel Principal',
                              style: TextStyle(
                                color: C.text,
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => _cerrarSesion(context),
                        icon: const Icon(Icons.logout_rounded, color: C.muted),
                        tooltip: 'Cerrar sesión',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GlassCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    borderColor: C.accent.withOpacity(0.2),
                    child: Row(
                      children: [
                        _Stat('${_alumnos.length}', 'Alumnos', C.accent),
                        _divider(),
                        _Stat('1', 'Docente', C.accent2),
                        _divider(),
                        _Stat('2025', 'Año', C.muted),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'ACCESOS RÁPIDOS',
                    style: TextStyle(
                      color: C.muted,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      ...items.map((e) => _MenuTile(item: e)),
                      const SizedBox(height: 8),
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

  Widget _divider() => Container(
        width: 1,
        height: 32,
        margin: const EdgeInsets.symmetric(horizontal: 16),
        color: C.border,
      );

  void _push(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  void _cerrarSesion(BuildContext ctx) {
    showDialog(
      context: ctx,
      builder: (c) => AlertDialog(
        backgroundColor: C.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: C.border),
        ),
        title: const Text(
          'Cerrar sesión',
          style: TextStyle(color: C.text, fontWeight: FontWeight.w800),
        ),
        content: const Text(
          '¿Seguro que quieres salir?',
          style: TextStyle(color: C.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Cancelar', style: TextStyle(color: C.muted)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(c);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            child: const Text('Salir', style: TextStyle(color: C.danger)),
          ),
        ],
      ),
    );
  }
}

class _Item {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  _Item(this.icon, this.label, this.color, this.onTap);
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _Stat(this.value, this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: C.muted, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final _Item item;

  const _MenuTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final label = item.label;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: C.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: item.color.withOpacity(0.2)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(item.icon, color: item.color, size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    color: C.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: item.color, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
