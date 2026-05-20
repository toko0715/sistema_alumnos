import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../widgets/glass_card.dart';

class FaqPage extends StatefulWidget {
  const FaqPage({super.key});

  @override
  State<FaqPage> createState() => _FaqPageState();
}

class _FaqPageState extends State<FaqPage> {
  final _faqs = const [
    (
      '¿Cómo registro un nuevo alumno?',
      'Ve al menú principal → "Registrar Alumno". Completa nombre, apellido y fecha de nacimiento, luego pulsa "Registrar Alumno".',
    ),
    (
      '¿Los datos se guardan permanentemente?',
      'No. Esta app es un lab de navegación. Los datos se mantienen solo durante la sesión activa y se borran al cerrar sesión o reiniciar.',
    ),
    (
      '¿Cómo veo todos los alumnos?',
      'Desde el menú principal selecciona "Listar Alumnos". Verás todos los registrados en la sesión actual.',
    ),
    (
      '¿Puedo editar mi perfil?',
      'En esta versión los datos del perfil son estáticos. Futuras versiones incluirán edición completa de perfil.',
    ),
    (
      '¿Qué pasa al cerrar sesión?',
      'Regresarás al login y todos los alumnos registrados se borrarán, ya que los datos no son persistentes.',
    ),
    (
      '¿Cuáles son las credenciales?',
      'Para este laboratorio: usuario "jheremy" y contraseña "12345".',
    ),
  ];

  int? _open;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Preguntas Frecuentes'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          GlassCard(
            borderColor: const Color(0xFFFF6B9D).withOpacity(0.3),
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B9D).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.quiz_rounded,
                    color: Color(0xFFFF6B9D),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Centro de ayuda',
                      style: TextStyle(
                        color: C.text,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Respuestas a dudas comunes',
                      style: TextStyle(color: C.muted, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(_faqs.length, (i) {
            final faq = _faqs[i];
            final isOpen = _open == i;
            return GestureDetector(
              onTap: () => setState(() => _open = isOpen ? null : i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isOpen ? C.accent.withOpacity(0.05) : C.card,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isOpen ? C.accent.withOpacity(0.4) : C.border,
                    width: isOpen ? 1.5 : 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${i + 1}'.padLeft(2, '0'),
                          style: TextStyle(
                            color: C.accent.withOpacity(0.5),
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            faq.$1,
                            style: TextStyle(
                              color: isOpen ? C.accent : C.text,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Icon(
                          isOpen ? Icons.remove_rounded : Icons.add_rounded,
                          color: isOpen ? C.accent : C.muted,
                          size: 20,
                        ),
                      ],
                    ),
                    if (isOpen) ...[
                      const SizedBox(height: 12),
                      Text(
                        faq.$2,
                        style: const TextStyle(
                          color: C.muted,
                          fontSize: 13,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
