import 'package:flutter/material.dart';
import '../models/ticket.dart';
import '../constant.dart';

class TicketDetailPage extends StatefulWidget {
  final Ticket ticket;
  final Function(Ticket updatedTicket) onUpdateTicket;

  const TicketDetailPage({
    super.key,
    required this.ticket,
    required this.onUpdateTicket,
  });

  @override
  State<TicketDetailPage> createState() => _TicketDetailPageState();
}

class _TicketDetailPageState extends State<TicketDetailPage> {
  late Ticket currentTicket;

  @override
  void initState() {
    super.initState();
    currentTicket = widget.ticket;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'In Progress':
        return Colors.orange;
      case 'Resolved':
        return Colors.green;
      case 'Open':
      default:
        return Colors.blue;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'hardware':
        return Icons.computer_rounded;
      case 'software':
        return Icons.code_rounded;
      case 'network':
        return Icons.wifi_rounded;
      default:
        return Icons.build_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final titleSuffix = AppConfig.isEvenNim ? ' - ${AppConfig.nim}' : '';

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail & Status Tiket$titleSuffix'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Badge & Category Header
            Row(
              children: [
                Chip(
                  avatar: Icon(_getCategoryIcon(currentTicket.category), size: 18),
                  label: Text(currentTicket.category),
                  backgroundColor: colorScheme.secondaryContainer,
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(currentTicket.status).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _getStatusColor(currentTicket.status),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    currentTicket.status,
                    style: TextStyle(
                      color: _getStatusColor(currentTicket.status),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Issue Title
            Text(
              currentTicket.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),

            // Description Card
            Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.description_outlined,
                            size: 20, color: colorScheme.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Deskripsi',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 20),
                    Text(
                      currentTicket.description,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Update Status Controls
            Text(
              'Perbarui Status',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ['Open', 'In Progress', 'Resolved'].map((status) {
                final isSelected = currentTicket.status == status;
                return ChoiceChip(
                  label: Text(
                    status == 'Open'
                        ? 'Terbuka (Open)'
                        : status == 'In Progress'
                            ? 'Dalam Proses (In Progress)'
                            : 'Selesai (Resolved)',
                  ),
                  selected: isSelected,
                  selectedColor: _getStatusColor(status).withOpacity(0.25),
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        currentTicket = currentTicket.copyWith(status: status);
                      });
                      widget.onUpdateTicket(currentTicket);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Status tiket diperbarui menjadi $status',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
