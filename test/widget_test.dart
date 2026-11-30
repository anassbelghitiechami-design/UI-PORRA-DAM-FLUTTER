import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:porra_dam/app/app.dart';

void main() {
  testWidgets('Sin alias se abre la bienvenida', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: PorraApp()));
    await tester.pumpAndSettle();
    expect(find.text('Entrar en la porra'), findsOneWidget);
  });
}
