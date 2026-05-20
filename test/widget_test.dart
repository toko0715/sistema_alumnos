import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sistema_alumnos/app.dart';

void main() {
  testWidgets('loads login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const EscuelaApp());
    await tester.pumpAndSettle();

    expect(find.text('EduApp'), findsWidgets);
    expect(find.text('Iniciar sesión'), findsOneWidget);
  });
}
