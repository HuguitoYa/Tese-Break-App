
import 'package:flutter_test/flutter_test.dart';
import 'package:app/main.dart';

void main() {
  testWidgets('TESE-BREAK muestra la pantalla inicial', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TeseBreakApp());

    expect(find.text('TESE-BREAK'), findsOneWidget);
    expect(
      find.text('Tus pedidos, más rápidos y sencillos'),
      findsOneWidget,
    );
  });
}
