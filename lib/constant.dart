class AppConfig {
  static const String nim = '20240801248';
  static const String studentName = 'Farizzi Rafli Hakim';
  static const String studentClass = 'KH001';
  static const String categoryNim = 'NIM Genap Paket 5 IT Support Ticketing';

  static const double fallbackLat = -6.1754;
  static const double fallbackLng = 106.8272;

  static bool get isEvenNim {
    if (nim.isEmpty) return true;
    final lastChar = nim[nim.length - 1];
    final lastDigit = int.tryParse(lastChar) ?? 0;
    return lastDigit % 2 == 0;
  }
}
