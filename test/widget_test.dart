// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tugas7/main.dart';

void main() {
  testWidgets('Menambah dan menghapus produk dari keranjang', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Daftar Produk'), findsOneWidget);
    expect(find.text('Laptop'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
    await tester.pump();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byTooltip('Buka keranjang'));
    await tester.pumpAndSettle();

    expect(find.text('Keranjang Anda'), findsOneWidget);
    expect(find.text('Laptop'), findsOneWidget);

    await tester.tap(find.text('Hapus').first);
    await tester.pump();

    expect(find.text('Keranjang masih kosong'), findsOneWidget);
  });
}
