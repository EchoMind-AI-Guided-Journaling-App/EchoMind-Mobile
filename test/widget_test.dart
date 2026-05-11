import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:echomind_mobile/app.dart';
import 'package:echomind_mobile/core/state/app_settings.dart';

void main() {
  testWidgets('EchoMind app builds', (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AppSettings(),
        child: const EchoMindApp(),
      ),
    );
    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
