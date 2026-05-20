import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/models/alumno.dart';
import '../widgets/glass_card.dart';
import '../widgets/neon_button.dart';

class RegistrarPage extends StatefulWidget {
  final void Function(Alumno) onAdd;

  const RegistrarPage({super.key, required this.onAdd});

  @override
  State<RegistrarPage> createState() => _RegistrarPageState();
}

class _RegistrarPageState extends State<RegistrarPage> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  DateTime? _fecha;

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: DateTime(2010),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: C.accent,
            surface: C.card,
          ),
          dialogBackgroundColor: C.card,
        ),
        child: child!,
      ),
    );
    if (d != null) setState(() => _fecha = d);
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_fecha == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Selecciona la fecha de nacimiento'),
            backgroundColor: C.danger,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        return;
      }
      widget.onAdd(
        Alumno(
          nombre: _nombreCtrl.text.trim(),
          apellido: _apellidoCtrl.text.trim(),
          fecha: _fecha!,
        ),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✓ ${_nombreCtrl.text} registrado'),
          backgroundColor: C.success,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final fechaTxt = _fecha == null
        ? 'Seleccionar fecha'
        : '${_fecha!.day.toString().padLeft(2, '0')}/${_fecha!.month.toString().padLeft(2, '0')}/${_fecha!.year}';

    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Registrar Alumno'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: C.accent2.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: C.accent2.withOpacity(0.3)),
                    ),
                    child: const Icon(
                      Icons.person_add_rounded,
                      color: C.accent2,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nuevo alumno',
                        style: TextStyle(
                          color: C.text,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Text(
                        'Completa los datos del formulario',
                        style: TextStyle(color: C.muted, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),
              GlassCard(
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nombreCtrl,
                      style: const TextStyle(color: C.text),
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Nombre',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _apellidoCtrl,
                      style: const TextStyle(color: C.text),
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Apellido',
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 14),
                    InkWell(
                      onTap: _pickDate,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: C.card,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: _fecha != null
                                ? C.accent.withOpacity(0.6)
                                : C.border,
                            width: _fecha != null ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_today_rounded,
                              color: _fecha != null ? C.accent : C.muted,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Fecha de nacimiento',
                                  style: TextStyle(
                                    color: C.muted,
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  fechaTxt,
                                  style: TextStyle(
                                    color: _fecha != null ? C.text : C.muted,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: C.muted,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              NeonButton(
                label: 'Registrar Alumno',
                onPressed: _submit,
                icon: Icons.check_rounded,
                color: C.accent2,
              ),
              const SizedBox(height: 10),
              NeonButton(
                label: 'Cancelar',
                onPressed: () => Navigator.pop(context),
                icon: Icons.close_rounded,
                color: C.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
