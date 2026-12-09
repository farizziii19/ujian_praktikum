import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import '../models/ticket.dart';

class TicketService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  static Future<File> _getLocalFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/tickets.json');
  }

  static Future<List<Ticket>> loadTicketsFromLocal() async {
    try {
      final file = await _getLocalFile();
      if (await file.exists()) {
        final content = await file.readAsString();
        if (content.trim().isNotEmpty) {
          final List<dynamic> jsonList = jsonDecode(content);
          return jsonList.map((e) => Ticket.fromJson(e as Map<String, dynamic>)).toList();
        }
      }
    } catch (e) {
      // If reading fails, return empty list to trigger API load
    }
    return [];
  }

  static Future<void> saveTicketsToLocal(List<Ticket> tickets) async {
    try {
      final file = await _getLocalFile();
      final jsonList = tickets.map((t) => t.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (_) {}
  }

  static Future<List<Ticket>> fetchInitialTickets() async {
    // Check local first
    List<Ticket> localTickets = await loadTicketsFromLocal();
    if (localTickets.isNotEmpty) {
      return localTickets;
    }

    // Fetch from API if local empty
    try {
      final response = await http.get(Uri.parse('$_baseUrl?_limit=5'));
      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body);
        final fetchedTickets = body.map((item) => Ticket.fromJson(item as Map<String, dynamic>)).toList();
        await saveTicketsToLocal(fetchedTickets);
        return fetchedTickets;
      }
    } catch (_) {
      // Fallback dummy tickets if offline
      final dummyTickets = _getFallbackDummyTickets();
      await saveTicketsToLocal(dummyTickets);
      return dummyTickets;
    }

    final dummyTickets = _getFallbackDummyTickets();
    await saveTicketsToLocal(dummyTickets);
    return dummyTickets;
  }

  static Future<Ticket?> createTicket(Ticket newTicket) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'title': newTicket.title,
          'body': newTicket.description,
          'category': newTicket.category,
          'status': newTicket.status,
          'userId': 1,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        // Return created ticket with assigned ID if any
        final data = jsonDecode(response.body);
        final assignedId = data['id'] is int ? data['id'] as int : DateTime.now().millisecondsSinceEpoch % 10000;
        return newTicket.copyWith(id: assignedId);
      }
    } catch (_) {}
    
    // Fallback offline creation
    final offlineId = DateTime.now().millisecondsSinceEpoch % 10000;
    return newTicket.copyWith(id: offlineId);
  }

  static Future<bool> deleteTicket(int id) async {
    try {
      final response = await http.delete(Uri.parse('$_baseUrl/$id'));
      return response.statusCode == 200;
    } catch (_) {
      return true; // proceed locally
    }
  }

  static List<Ticket> _getFallbackDummyTickets() {
    return [
      Ticket(
        id: 1,
        title: 'Komputer Lab 2 Tidak Menyala',
        description: 'Layar blank hitam dan indikator daya berkedip.',
        category: 'Hardware',
        status: 'Open',
      ),
      Ticket(
        id: 2,
        title: 'Gagal Login Portal Mahasiswa',
        description: 'Mendapat error 500 saat memasukkan kredensial.',
        category: 'Software',
        status: 'In Progress',
      ),
      Ticket(
        id: 3,
        title: 'Koneksi Wi-Fi Gedung B Terputus',
        description: 'Sinyal Wi-Fi tidak terdeteksi di lantai 3.',
        category: 'Network',
        status: 'Open',
      ),
      Ticket(
        id: 4,
        title: 'Printer Ruang Dosen Jammed',
        description: 'Kertas tersangkut di roller bagian belakang.',
        category: 'Hardware',
        status: 'Resolved',
      ),
      Ticket(
        id: 5,
        title: 'Lisensi IDE Expired',
        description: 'Perlu pembaharuan lisensi Android Studio/VS Code.',
        category: 'Software',
        status: 'Open',
      ),
    ];
  }
}
