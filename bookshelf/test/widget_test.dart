import 'package:flutter_test/flutter_test.dart';

import 'package:bookshelf/main.dart';

void main() {
  testWidgets('HomeScreen shows demo catalog', (WidgetTester tester) async {
    await tester.pumpWidget(const BookShelfApp());

    expect(find.text('Моя библиотека'), findsOneWidget);
    expect(find.text('Книг: 8'), findsOneWidget);
    expect(find.text('Этюд в багровых тонах'), findsOneWidget);
    expect(find.text('А. К. Дойл, 2017'), findsOneWidget);
  });
}
