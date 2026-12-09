import 'package:flutter/material.dart';

class AppStrings {
  static final Map<String, Map<String, String>> _localizedValues = {
    'id': {
      'appTitle': 'IT Support Ticketing',
      'navTickets': 'Tiket',
      'navCreate': 'Buat Laporan',
      'navSummary': 'Ringkasan & Pengaturan',
      'ticketListTitle': 'Tiket IT Support',
      'createTicketTitle': 'Buat Laporan Tiket Baru',
      'detailTicketTitle': 'Detail & Status Tiket',
      'summaryTitle': 'Ringkasan Status & Pengaturan',
      'splashSubtitle': 'Layanan Pelaporan Masalah IT Kampus',
      'enterAppButton': 'Masuk ke Layanan IT Support',
      'delete': 'Hapus',
      'issueTitle': 'Judul Kendala',
      'description': 'Deskripsi',
      'category': 'Kategori',
      'hardware': 'Hardware',
      'software': 'Software',
      'network': 'Jaringan',
      'open': 'Terbuka',
      'inProgress': 'Dalam Proses',
      'resolved': 'Selesai',
      'reportSummary': 'Ringkasan Laporan',
      'location': 'Lokasi',
      'darkMode': 'Mode Gelap',
      'language': 'Bahasa',
      'enterIssueTitle': 'Masukkan judul kendala',
      'enterDescription': 'Masukkan deskripsi',
      'getLocation': 'Ambil Lokasi (LBS)',
      'submitReport': 'Kirim Laporan Tiket',
      'status': 'Status Tiket',
      'updateStatus': 'Perbarui Status',
      'totalTickets': 'Total Tiket',
      'studentProfile': 'Profil Pelapor',
      'studentName': 'Nama Mahasiswa',
      'studentNim': 'NIM',
      'studentClass': 'Kelas',
      'nimCategory': 'Kategori NIM',
      'validationTitleEmpty': 'Judul kendala tidak boleh kosong!',
      'validationDescEmpty': 'Deskripsi tidak boleh kosong!',
      'ticketCreatedSuccess': 'Laporan tiket berhasil dibuat!',
      'ticketDeletedSuccess': 'Tiket berhasil dihapus!',
      'ticketStatusUpdated': 'Status tiket diperbarui menjadi',
      'allFilter': 'Semua',
      'coordinates': 'Koordinat',
    },
    'en': {
      'appTitle': 'IT Support Ticketing',
      'navTickets': 'Tickets',
      'navCreate': 'Create Report',
      'navSummary': 'Summary & Settings',
      'ticketListTitle': 'IT Support Tickets',
      'createTicketTitle': 'Create New Ticket Report',
      'detailTicketTitle': 'Ticket Detail & Status',
      'summaryTitle': 'Status Summary & Settings',
      'splashSubtitle': 'Campus IT Issue Reporting Service',
      'enterAppButton': 'Enter IT Support Service',
      'delete': 'Delete',
      'issueTitle': 'Issue Title',
      'description': 'Description',
      'category': 'Category',
      'hardware': 'Hardware',
      'software': 'Software',
      'network': 'Network',
      'open': 'Open',
      'inProgress': 'In Progress',
      'resolved': 'Resolved',
      'reportSummary': 'Report Summary',
      'location': 'Location',
      'darkMode': 'Dark Mode',
      'language': 'Language',
      'enterIssueTitle': 'Enter issue title',
      'enterDescription': 'Enter description',
      'getLocation': 'Get Location (LBS)',
      'submitReport': 'Submit Ticket Report',
      'status': 'Ticket Status',
      'updateStatus': 'Update Status',
      'totalTickets': 'Total Tickets',
      'studentProfile': 'Reporter Profile',
      'studentName': 'Student Name',
      'studentNim': 'NIM',
      'studentClass': 'Class',
      'nimCategory': 'NIM Category',
      'validationTitleEmpty': 'Issue title cannot be empty!',
      'validationDescEmpty': 'Description cannot be empty!',
      'ticketCreatedSuccess': 'Ticket report successfully created!',
      'ticketDeletedSuccess': 'Ticket successfully deleted!',
      'ticketStatusUpdated': 'Ticket status updated to',
      'allFilter': 'All',
      'coordinates': 'Coordinates',
    },
  };

  static String get(String key, String localeCode) {
    return _localizedValues[localeCode]?[key] ?? _localizedValues['id']?[key] ?? key;
  }
}

class LanguageNotifier extends ChangeNotifier {
  String _localeCode = 'id'; // Default ID for NIM Genap

  String get localeCode => _localeCode;

  void setLocale(String code) {
    if (_localeCode != code) {
      _localeCode = code;
      notifyListeners();
    }
  }

  void toggleLanguage() {
    _localeCode = _localeCode == 'id' ? 'en' : 'id';
    notifyListeners();
  }
}

class ThemeNotifier extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}
