import 'package:flutter_test/flutter_test.dart';
import 'package:recetario_app/main.dart';

void main() {
  testWidgets('Carga inicial de RecetarioApp', (WidgetTester tester) async {
    await tester.pumpWidget(const RecetarioApp());
    expect(find.text('Recetario Ecotec'), findsOneWidget);
  });
}
