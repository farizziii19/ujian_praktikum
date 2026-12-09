import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/models/ticket.dart';

void main() {
  group('1. Unit Test Model Ticket (Ticket.fromJson)', () {
    test('Uji konversi data JSON API standar menjadi objek Ticket', () {
      final json = {
        'id': 1,
        'title': 'Komputer tidak menyala - 20240801248',
        'body': 'Komputer di Lab 2 tidak dapat dinyalakan.',
        'category': 'Hardware',
        'status': 'Open',
      };

      final ticket = Ticket.fromJson(json);

      expect(ticket.id, 1);
      expect(ticket.title, 'Komputer tidak menyala - 20240801248');
      expect(ticket.description, 'Komputer di Lab 2 tidak dapat dinyalakan.');
      expect(ticket.category, 'Hardware');
      expect(ticket.status, 'Open');
    });

    test('Uji fallback default values jika data JSON parsial', () {
      final json = {
        'id': 2,
        'title': 'Issue Network',
      };

      final ticket = Ticket.fromJson(json);

      expect(ticket.id, 2);
      expect(ticket.title, 'Issue Network');
      expect(ticket.status, 'Open');
    });
  });

  group('2. Unit Test Rekap Status Tiket', () {
    test('Uji penghitungan jumlah tiket berdasarkan masing-masing status (Open, In Progress, Resolved)', () {
      final tickets = [
        Ticket(
          id: 1,
          title: 'Tiket 1',
          description: 'Desc 1',
          category: 'Hardware',
          status: 'Open',
        ),
        Ticket(
          id: 2,
          title: 'Tiket 2',
          description: 'Desc 2',
          category: 'Software',
          status: 'In Progress',
        ),
        Ticket(
          id: 3,
          title: 'Tiket 3',
          description: 'Desc 3',
          category: 'Network',
          status: 'Open',
        ),
        Ticket(
          id: 4,
          title: 'Tiket 4',
          description: 'Desc 4',
          category: 'Hardware',
          status: 'Resolved',
        ),
      ];

      final openCount = tickets.where((t) => t.status == 'Open').length;
      final inProgressCount = tickets.where((t) => t.status == 'In Progress').length;
      final resolvedCount = tickets.where((t) => t.status == 'Resolved').length;
      final totalCount = tickets.length;

      expect(openCount, 2);
      expect(inProgressCount, 1);
      expect(resolvedCount, 1);
      expect(totalCount, 4);
    });
  });
}
