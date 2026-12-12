import 'package:flutter/material.dart';
import 'package:flutter_demo_book/core/injection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_demo_book/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await sl.reset();
    initDependencies();
  });

  group('end-to-end', () {
    testWidgets('loads and displays IP info on launch', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.text('IP'), findsOneWidget);
      expect(find.text('City'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });
  });

  testWidgets('refresh re-fetches and still shows data', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();

    await tester.pumpAndSettle(const Duration(seconds: 10));


    expect(find.text('IP'), findsOneWidget);
    expect(find.text('City'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
