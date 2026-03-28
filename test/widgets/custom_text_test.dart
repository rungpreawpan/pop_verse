import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tpop_platform/widgets/custom_text.dart';

void main() {
  group('CustomText', () {
    Widget buildTestWidget(CustomText customText) {
      return MaterialApp(
        home: Scaffold(body: customText),
      );
    }

    testWidgets('displays text correctly', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Hello World'),
      ));

      expect(find.text('Hello World'), findsOneWidget);
    });

    testWidgets('applies body variant by default', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Test Body'),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.fontSize, 13);
    });

    testWidgets('applies display variant', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Test Display', variant: TextVariant.display),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.fontSize, 28);
      expect(textWidget.style?.fontWeight, FontWeight.bold);
    });

    testWidgets('applies headline variant', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Test Headline', variant: TextVariant.headline),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.fontSize, 20);
      expect(textWidget.style?.fontWeight, FontWeight.w700);
    });

    testWidgets('applies title variant', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Test Title', variant: TextVariant.title),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.fontSize, 16);
      expect(textWidget.style?.fontWeight, FontWeight.w600);
    });

    testWidgets('applies label variant', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Test Label', variant: TextVariant.label),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.fontSize, 12);
      expect(textWidget.style?.fontWeight, FontWeight.w600);
    });

    testWidgets('applies hint variant', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Test Hint', variant: TextVariant.hint),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.fontSize, 12);
      expect(textWidget.style?.fontWeight, FontWeight.normal);
    });

    testWidgets('overrides color', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Red Text', color: Colors.red),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.color, Colors.red);
    });

    testWidgets('overrides fontSize', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Big Text', fontSize: 40),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.fontSize, 40);
    });

    testWidgets('applies textAlign', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText('Centered', textAlign: TextAlign.center),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.textAlign, TextAlign.center);
    });

    testWidgets('applies maxLines and overflow', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        const CustomText(
          'Long text',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ));

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.maxLines, 1);
      expect(textWidget.overflow, TextOverflow.ellipsis);
    });
  });
}
