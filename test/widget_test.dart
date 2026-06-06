import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_smoke_workshop/main.dart';

void main() {
  testWidgets('muestra la pantalla principal del workshop', (tester) async {
    await tester.pumpWidget(const FlutterSmokeShopApp());

    expect(find.text('Flutter Smoke Shop'), findsWidgets);
    expect(find.text('4 productos disponibles'), findsOneWidget);
    expect(find.text('Café'), findsOneWidget);
    expect(find.text('Pan artesanal'), findsOneWidget);
  });
}
