import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:currency_exchange_project/main.dart';

void main() {
  testWidgets('App launches and shows the home screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Currency Converter'), findsOneWidget);
    expect(find.text('Welcome to Currency Converter'), findsOneWidget);
  });
}
