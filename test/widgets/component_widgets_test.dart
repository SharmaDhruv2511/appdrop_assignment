import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:appdrop/models/banner_component.dart';
import 'package:appdrop/models/text_component.dart';
import 'package:appdrop/widgets/banner_widget.dart';
import 'package:appdrop/widgets/text_widget.dart';

void main() {
  group('BannerWidget', () {
    testWidgets('should render with correct properties', (
      WidgetTester tester,
    ) async {
      final component = BannerComponent(
        image: 'https://example.com/image.png',
        height: 200,
        padding: 16,
        radius: 12,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: BannerWidget(component: component)),
        ),
      );

      expect(find.byType(BannerWidget), findsOneWidget);
    });
  });

  group('TextBlockWidget', () {
    testWidgets('should render text with correct style', (
      WidgetTester tester,
    ) async {
      final component = TextComponent(
        value: 'Test Text',
        size: 20,
        weight: FontWeight.bold,
        align: TextAlign.center,
        padding: 16,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: TextBlockWidget(component: component)),
        ),
      );

      expect(find.text('Test Text'), findsOneWidget);

      final textWidget = tester.widget<Text>(find.text('Test Text'));
      expect(textWidget.style?.fontSize, 20);
      expect(textWidget.style?.fontWeight, FontWeight.bold);
      expect(textWidget.textAlign, TextAlign.center);
    });
  });
}
