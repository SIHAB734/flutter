import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_optimal/main.dart';

void main() {
  testWidgets('App loads and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Cek apakah judul muncul
    expect(find.text('Optimization Example'), findsOneWidget);
  });
}