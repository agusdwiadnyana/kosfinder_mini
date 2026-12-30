import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('Kos list can be searched and favorited', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('KosFinder Mini'), findsOneWidget);
    expect(dummyKosList, hasLength(6));
    expect(find.byType(Card), findsWidgets);

    await tester.enterText(find.byType(TextField), 'melati');
    await tester.pump();

    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Rp750.000/bulan'), findsOneWidget);
    expect(find.byTooltip('Hapus pencarian'), findsOneWidget);

    await tester.tap(find.byTooltip('Tambah ke favorit'));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus dari favorit'));
    await tester.pump();
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'tidak ada');
    await tester.pump();
    expect(find.text('Kos tidak ditemukan.'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus pencarian'));
    await tester.pump();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      isEmpty,
    );
    expect(find.text('Kos tidak ditemukan.'), findsNothing);
    expect(find.byType(Card), findsWidgets);

    await tester.enterText(find.byType(TextField), 'bintang');
    await tester.pump();
    expect(find.text('Rp1.200.000/bulan'), findsOneWidget);
  });
}
