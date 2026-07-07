import 'package:flowbit/app/flowbit_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('Flowbit dashboard is shown first', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: FlowbitApp()));

    // DummyProjectRepository waits briefly, so the test advances the clock until data appears.
    await tester.pumpAndSettle();

    expect(find.text('Flowbit'), findsWidgets);
    expect(find.text('ロボコン全体進捗'), findsOneWidget);
    expect(find.text('班別進捗'), findsOneWidget);
  });
}
