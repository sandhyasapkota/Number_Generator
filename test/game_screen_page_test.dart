import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/pages/game_screen_page.dart';

void main() {
  testWidgets('shows the score only after ten rounds and tapping result', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: GamaeScreenPage()));

    expect(find.text('Round:1/10'), findsOneWidget);
    expect(find.textContaining('Correct:'), findsNothing);
    expect(find.textContaining('Incorrect:'), findsNothing);

    for (var round = 0; round < 10; round++) {
      await tester.tap(find.byType(ElevatedButton).first);
      await tester.pump();
    }

    expect(find.text('Game Completed(10/10)'), findsOneWidget);
    expect(find.text('Show Result'), findsOneWidget);
    expect(find.textContaining('Correct:'), findsNothing);
    expect(find.textContaining('Incorrect:'), findsNothing);

    await tester.tap(find.text('Show Result'));
    await tester.pump();

    final correctText = tester.widget<Text>(find.textContaining('Correct:'));
    final incorrectText = tester.widget<Text>(
      find.textContaining('Incorrect:'),
    );
    final correct = int.parse(correctText.data!.split(': ').last);
    final incorrect = int.parse(incorrectText.data!.split(': ').last);

    expect(correct + incorrect, 10);
    expect(find.text('Show Result'), findsNothing);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            ['You Won', 'You Lose', 'It\'s a Tie!'].contains(widget.data),
      ),
      findsOneWidget,
    );
  });
}
