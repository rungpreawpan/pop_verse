import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tpop_platform/widgets/custom_button.dart';

void main() {
  group('CustomButton', () {
    Widget buildTestWidget({
      String label = 'Test Button',
      VoidCallback? onPressed,
      bool isLoading = false,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: CustomButton(
            label: label,
            onPressed: onPressed,
            isLoading: isLoading,
          ),
        ),
      );
    }

    testWidgets('displays label text', (tester) async {
      await tester.pumpWidget(buildTestWidget(label: 'Buy Now'));
      expect(find.text('Buy Now'), findsOneWidget);
    });

    testWidgets('shows CircularProgressIndicator when loading', (tester) async {
      await tester.pumpWidget(buildTestWidget(isLoading: true));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Test Button'), findsNothing);
    });

    testWidgets('hides label when loading', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        label: 'Submit',
        isLoading: true,
      ));
      expect(find.text('Submit'), findsNothing);
    });

    testWidgets('calls onPressed when tapped', (tester) async {
      var tapped = false;
      await tester.pumpWidget(buildTestWidget(
        onPressed: () => tapped = true,
      ));

      await tester.tap(find.byType(InkWell));
      await tester.pumpAndSettle();

      expect(tapped, true);
    });

    testWidgets('does not call onPressed when disabled (null)', (tester) async {
      var tapped = false;
      await tester.pumpWidget(buildTestWidget(onPressed: null));

      await tester.tap(find.byType(InkWell));
      await tester.pumpAndSettle();

      expect(tapped, false);
    });

    testWidgets('does not call onPressed when loading', (tester) async {
      var tapped = false;
      await tester.pumpWidget(buildTestWidget(
        onPressed: () => tapped = true,
        isLoading: true,
      ));

      await tester.tap(find.byType(InkWell));
      await tester.pump();

      expect(tapped, false);
    });

    testWidgets('renders without errors', (tester) async {
      await tester.pumpWidget(buildTestWidget(
        label: 'OK',
        onPressed: () {},
      ));

      expect(find.byType(CustomButton), findsOneWidget);
    });
  });
}
