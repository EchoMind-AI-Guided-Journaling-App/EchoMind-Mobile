import 'package:flutter_test/flutter_test.dart';

import 'package:echomind_mobile/app.dart';

void main() {
  testWidgets('EchoMind app builds', (WidgetTester tester) async {
    await tester.pumpWidget(const EchoMindApp());
    expect(find.text('EchoMind'), findsOneWidget);
  });
}
