import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Contador aumenta correctamente', (WidgetTester tester) async {
    // Construir la app
    await tester.pumpWidget(MyApp());

    // Verificar valor inicial (5)
    expect(find.text('5'), findsOneWidget);

    // Tocar botón AUMENTAR
    await tester.tap(find.text('AUMENTAR'));
    await tester.pump();

    // Verificar que aumentó a 6
    expect(find.text('6'), findsOneWidget);
  });
}
