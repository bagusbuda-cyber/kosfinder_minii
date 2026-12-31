import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_minii/main.dart';

void main() {
  testWidgets('shows kos cards with monthly prices', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('KosFinder Mini'), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Bandung, Jawa Barat'), findsOneWidget);
    expect(find.text('Rp 850.000 / bulan'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Kos Dahlia'),
      300,
      scrollable: find.descendant(
        of: find.byType(ListView),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('Kos Dahlia'), findsOneWidget);
  });

  testWidgets('search matches names case-insensitively and shows empty state',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    final searchField = find.byType(EditableText);

    await tester.enterText(searchField, 'kOs MeLaTi');
    await tester.pumpAndSettle();

    expect(find.text('Nama kos'), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Kenanga'), findsNothing);

    await tester.enterText(searchField, 'kos yang tidak ada');
    await tester.pumpAndSettle();
    expect(find.text('Kos tidak ditemukan'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pumpAndSettle();
    expect(find.text('Kos tidak ditemukan'), findsNothing);
    expect(find.text('Kos Melati'), findsOneWidget);
  });

  testWidgets('favorite button toggles its selected state',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    final addFavoriteButton = find.byTooltip('Tambahkan ke favorit').first;

    await tester.tap(addFavoriteButton);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hapus dari favorit'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus dari favorit'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Tambahkan ke favorit'), findsAtLeastNWidgets(1));
  });

  testWidgets('favorite state stays with the kos while searching',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byTooltip('Tambahkan ke favorit').first);
    await tester.pumpAndSettle();

    final searchField = find.byType(EditableText);
    await tester.enterText(searchField, 'mawar');
    await tester.pumpAndSettle();
    expect(find.byTooltip('Hapus dari favorit'), findsNothing);

    await tester.enterText(searchField, 'melati');
    await tester.pumpAndSettle();
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.byTooltip('Hapus dari favorit'), findsOneWidget);
  });
}
