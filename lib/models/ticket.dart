class Ticket {
  final int id;
  final String title;
  final String description;
  final String category; // Hardware, Software, Network
  final String status; // Open, In Progress, Resolved

  Ticket({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    final idVal = json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? '0') ?? 0;
    
    final categories = ['Hardware', 'Software', 'Network'];
    final defaultCat = categories[idVal % categories.length];

    final titleStr = json['title']?.toString() ?? 'Ticket #$idVal';
    final bodyStr = json['body']?.toString() ?? json['description']?.toString() ?? 'Deskripsi laporan kendala IT.';
    final catStr = json['category']?.toString() ?? defaultCat;
    final statusStr = json['status']?.toString() ?? 'Open';

    return Ticket(
      id: idVal,
      title: titleStr,
      description: bodyStr,
      category: catStr,
      status: statusStr,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'body': description,
      'category': category,
      'status': status,
    };
  }

  Ticket copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    String? status,
  }) {
    return Ticket(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      status: status ?? this.status,
    );
  }
}
