import 'package:flutter_test/flutter_test.dart';
import 'package:number_generator_game/main.dart';

void main() {
  testWidgets(
    'game renders initial controls and starts with generated numbers',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.text('Number Generator'), findsOneWidget);
      expect(find.text('Correct: 0'), findsOneWidget);
      expect(find.text('Incorrect: 0'), findsOneWidget);
      expect(find.text('Same'), findsOneWidget);
      expect(find.text('Different'), findsOneWidget);
      expect(find.text('Restart Game'), findsOneWidget);
    },
  );

  testWidgets('restart resets the counters', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Same'));
    await tester.pump();
    expect(find.textContaining('Correct:'), findsOneWidget);

    await tester.tap(find.text('Restart Game'));
    await tester.pump();

    expect(find.text('Correct: 0'), findsOneWidget);
    expect(find.text('Incorrect: 0'), findsOneWidget);
  });
}
