import 'package:chill_ghar/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget createApp() {
    return const ProviderScope(child: ChillGharApp());
  }

  testWidgets('Explore screen displays categories, popular, and recommended', (
    tester,
  ) async {
    await tester.pumpWidget(createApp());
    await tester.pumpAndSettle();

    expect(find.text('Salaam, Ayesha'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Cleaning'), findsOneWidget);
    expect(find.text('Car wash'), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -380));
    await tester.pumpAndSettle();

    expect(find.text('Popular services'), findsOneWidget);
    expect(find.text('Home cleaning'), findsWidgets);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -380));
    await tester.pumpAndSettle();

    expect(find.text('Recommended for you'), findsOneWidget);
  });

  testWidgets(
    'Category navigation, search, price filter, sort, and empty state',
    (tester) async {
      await tester.pumpWidget(createApp());
      await tester.pumpAndSettle();

      // Navigate from Explore -> Service Listing by tapping Cleaning category.
      await tester.tap(find.text('Cleaning').first);
      await tester.pumpAndSettle();

      expect(find.text('Home cleaning'), findsOneWidget);
      expect(find.text('Bathroom cleaning'), findsOneWidget);

      // Switch to All and apply price filter Under Rs 600.
      await tester.tap(find.text('All').first);
      await tester.pumpAndSettle();
      expect(find.text('9 services found'), findsOneWidget);

      await tester.tap(find.text('Under Rs 600'));
      await tester.pumpAndSettle();
      expect(find.text('3 services found'), findsOneWidget);

      // Sort by Price: Low to High.
      await tester.tap(find.text('Sort'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Price: Low to High'));
      await tester.pumpAndSettle();
      expect(find.text('Price: Low to High'), findsOneWidget);

      // Trigger empty search result and verify Clear all filters works.
      await tester.enterText(find.byType(TextField), 'nonexistent-xyz');
      await tester.pumpAndSettle();
      expect(find.text('No services match "nonexistent-xyz"'), findsOneWidget);

      await tester.tap(find.text('Clear all filters'));
      await tester.pumpAndSettle();
      expect(find.text('9 services found'), findsOneWidget);
    },
  );

  testWidgets('Service details switches packages, updates total, and adds to cart', (
    tester,
  ) async {
    await tester.pumpWidget(createApp());
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Car wash at home'),
      250,
      scrollable: find.byType(Scrollable).first,
    );

    // Open Car wash at home from Popular services.
    await tester.tap(find.text('Car wash at home').first);
    await tester.pumpAndSettle();

    expect(find.text('Car wash at home'), findsOneWidget);
    expect(find.text('Choose a package'), findsOneWidget);
    expect(find.text('Basic'), findsOneWidget);
    expect(find.text('Standard'), findsOneWidget);
    expect(find.text('Premium'), findsOneWidget);

    // Default Standard package selected -> Rs 1,600 in bottom Total bar & Standard included list.
    expect(find.text('Total'), findsOneWidget);
    expect(find.text('Rs 1,600'), findsNWidgets(2));
    expect(
      find.text('Partner brings water, foam and all tools'),
      findsOneWidget,
    );

    // Select Premium package -> Total and "What is included" update dynamically.
    await tester.scrollUntilVisible(
      find.text('Full detailing'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Full detailing'));
    await tester.pumpAndSettle();
    expect(find.text('Rs 4,500'), findsNWidgets(2));
    expect(find.text('Partner brings water, foam and all tools'), findsNothing);
    expect(
      find.text('Deep seat & carpet stain extraction + AC vent sanitizing'),
      findsOneWidget,
    );

    // Add to cart -> cart badge updates to 1 and SnackBar confirms.
    await tester.tap(find.text('Add to cart'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
    expect(
      find.text('Added Full detailing (Premium) · Rs 4,500'),
      findsOneWidget,
    );

    // Scroll back to top, navigate back while SnackBar is visible, then tap View cart safely.
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, 400));
    await tester.pump();
    await tester.tap(find.byTooltip('Go back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('View cart'));
    await tester.pumpAndSettle();
    expect(find.text('Your Cart'), findsOneWidget);
    expect(find.text('Cart Total'), findsOneWidget);

    // Close cart sheet and verify the SnackBar auto-dismisses.
    await tester.tapAt(const Offset(20, 20));
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(
      find.text('Added Full detailing (Premium) · Rs 4,500'),
      findsNothing,
    );
  });

  testWidgets('Back from Service Details after Listing returns to Explore Home', (
    tester,
  ) async {
    await tester.pumpWidget(createApp());
    await tester.pumpAndSettle();

    // Explore -> Laundry (Service Listing) -> Laundry service at home (Details).
    await tester.tap(find.text('Laundry').first);
    await tester.pumpAndSettle();
    expect(find.text('Laundry service at home'), findsOneWidget);

    await tester.tap(find.text('Laundry service at home'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a package'), findsOneWidget);

    // Back from Details returns directly to Explore Home, not Listing.
    await tester.tap(find.byTooltip('Go back'));
    await tester.pumpAndSettle();
    expect(find.text('Salaam, Ayesha'), findsOneWidget);
    expect(find.text('1 service found'), findsNothing);
  });

  testWidgets(
    'Explore search finds all services including mehndi immediately',
    (tester) async {
      await tester.pumpWidget(createApp());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'mehndi');
      await tester.pumpAndSettle();

      expect(find.text('Search results (1)'), findsOneWidget);
      expect(find.text('Mehndi & festive care'), findsOneWidget);

      // Filter & sort navigates to Service Listing with the query pre-filled.
      await tester.tap(find.text('Filter & sort'));
      await tester.pumpAndSettle();
      expect(find.text('1 service found'), findsOneWidget);
      expect(find.text('Mehndi & festive care'), findsOneWidget);
    },
  );
}
