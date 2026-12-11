import 'package:flutter_test/flutter_test.dart';

import 'package:laundry_modern/main.dart';

void main() {
  testWidgets('Milestone 0 home screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Laundry Modern — Milestone 0'), findsWidgets);
    expect(find.text('Aplikasi berhasil dibuka.'), findsOneWidget);
  });
}
