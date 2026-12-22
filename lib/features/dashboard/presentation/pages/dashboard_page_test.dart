import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myffsc/features/dashboard/presentation/pages/dashboard_page.dart';

void main() {
  group('DashboardPage - En-tête responsive', () {
    testWidgets(
      'Tronque un nom de 40 caractères avec ellipse sans chevaucher le badge de points',
      (WidgetTester tester) async {
        // 1. Simuler un écran de 320 px de large
        tester.view.physicalSize = const Size(320, 800);
        tester.view.devicePixelRatio = 1.0;

        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        // 2. Chaîne de test de exactement 40 caractères
        const String longName = 'Jean-Baptiste Emmanuel Zora de la Rochef';
        expect(longName.length, 40);

        await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);

        final Finder nameFinder = find.text(longName);
        expect(nameFinder, findsOneWidget);

        final Text nameWidget = tester.widget<Text>(nameFinder);
        expect(nameWidget.maxLines, 1);
        expect(nameWidget.overflow, TextOverflow.ellipsis);

        final Finder badgeFinder = find.textContaining('1250');
        expect(badgeFinder, findsOneWidget);

        final Rect nameRect = tester.getRect(nameFinder);
        final Rect badgeRect = tester.getRect(badgeFinder);

        // Vérifie que le texte du nom ne chevauche pas le badge de points
        expect(nameRect.right, lessThanOrEqualTo(badgeRect.left));

        // Vérifie que le badge reste entièrement dans les 320 px de l'écran
        expect(badgeRect.right, lessThanOrEqualTo(320.0));
        expect(badgeRect.left, greaterThan(0.0));
      },
    );
  });
}
