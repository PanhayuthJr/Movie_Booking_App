import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_flutter/main.dart';

void main() {
  testWidgets('Movie Flix smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: MovieApp(),
      ),
    );

    // Verify that the app title is present
    expect(find.text('MOVIE FLIX'), findsOneWidget);
  });
}
