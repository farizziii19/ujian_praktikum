import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/constant.dart';
import 'package:ujian_praktikum/main.dart';
import 'package:ujian_praktikum/ui/ticket_detail_page.dart';
import 'package:ujian_praktikum/models/ticket.dart';

void main() {
  testWidgets('Widget Test - Verifikasi Splash Screen dan Identitas NIM', (WidgetTester tester) async {
    await tester.pumpWidget(const ItSupportApp());

    // Verify Title and NIM on Splash Screen
    expect(find.text('IT Support Ticketing'), findsOneWidget);
    expect(find.textContaining(AppConfig.nim), findsOneWidget);
    expect(find.textContaining(AppConfig.studentName), findsOneWidget);

    // Verify Entry Button
    expect(find.text('Masuk ke Layanan IT Support'), findsOneWidget);
  });

  testWidgets('Widget Test - Verifikasi Navigation & Judul AppBar memuat NIM', (WidgetTester tester) async {
    await tester.pumpWidget(const ItSupportApp());

    // Tap entry button to open main scaffold
    await tester.tap(find.text('Masuk ke Layanan IT Support'));
    await tester.pumpAndSettle();

    // Verify AppBar Title contains NIM
    expect(find.textContaining(AppConfig.nim), findsWidgets);
  });

  testWidgets('Widget Test - Verifikasi Tampilan Detail Tiket & Badge Status', (WidgetTester tester) async {
    final sampleTicket = Ticket(
      id: 99,
      title: 'Uji Komputer Lab 1 - ${AppConfig.nim}',
      description: 'Masalah pada monitor bergaris.',
      category: 'Hardware',
      status: 'In Progress',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: TicketDetailPage(
          ticket: sampleTicket,
          onUpdateTicket: (_) {},
        ),
      ),
    );

    // Verify Title and Description on Detail Page
    expect(find.text('Uji Komputer Lab 1 - ${AppConfig.nim}'), findsOneWidget);
    expect(find.text('Masalah pada monitor bergaris.'), findsOneWidget);

    // Verify Category & Status Badge
    expect(find.text('Hardware'), findsOneWidget);
    expect(find.text('In Progress'), findsWidgets);
  });
}
