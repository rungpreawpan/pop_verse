import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:tpop_platform/widgets/custom_back_button.dart';

void main() {
  group('CustomBackButton', () {
    setUp(() {
      Get.testMode = true;
    });

    tearDown(() {
      Get.reset();
    });

    testWidgets('renders back arrow icon', (tester) async {
      await tester.pumpWidget(
        const GetMaterialApp(
          home: Scaffold(
            appBar: null,
            body: CustomBackButton(),
          ),
        ),
      );

      expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);
    });

    testWidgets('is tappable', (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(
          home: Scaffold(body: const CustomBackButton()),
        ),
      );

      // Should not throw when tapped
      await tester.tap(find.byType(InkWell));
      await tester.pumpAndSettle();
    });

    testWidgets('wraps icon in a decorated container', (tester) async {
      await tester.pumpWidget(
        const GetMaterialApp(
          home: Scaffold(body: CustomBackButton()),
        ),
      );

      expect(find.byType(Container), findsWidgets);
      expect(find.byType(InkWell), findsOneWidget);
    });
  });
}
