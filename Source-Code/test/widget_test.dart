import 'package:confide_circle/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app starts and shows primary navigation', (tester) async {
    await tester.pumpWidget(const ConfideCircleApp());
    await tester.pumpAndSettle();

    expect(find.text('Take a quiet moment'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Journal'), findsOneWidget);
  });
}
