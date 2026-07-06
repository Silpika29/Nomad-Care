import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nomadcare/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: NomadCareApp(),
      ),
    );

    // Verify that the app title 'NomadCare' is present on the splash screen.
    expect(find.text('NomadCare'), findsOneWidget);
  });
}
