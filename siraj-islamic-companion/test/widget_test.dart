import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:siraj/features/home/presentation/home_page.dart';

void main() {
  testWidgets('SIRAJ home renders responsive feature tiles', (tester) async {
    await tester.view.setPhysicalSize(const Size(900, 1400));
    await tester.view.setDevicePixelRatio(1);
    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    expect(find.text('SIRAJ'), findsOneWidget);
    expect(find.text('Prayer & Ramadan times'), findsOneWidget);
    await tester.view.resetPhysicalSize();
    await tester.view.resetDevicePixelRatio();
  });
}
