import 'package:flutter_test/flutter_test.dart';
import 'package:community_board/main.dart';

void main() {
  testWidgets('App loads and shows HomeScreen', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text('Community Board'), findsOneWidget);
  });
}
