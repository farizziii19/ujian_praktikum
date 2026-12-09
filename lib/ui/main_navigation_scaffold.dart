import 'package:flutter/material.dart';
import '../constant.dart';
import '../models/ticket.dart';
import '../services/ticket_service.dart';
import '../theme_notifier.dart';
import 'ticket_list_page.dart';
import 'create_ticket_page.dart';
import 'summary_settings_page.dart';

class MainNavigationScaffold extends StatefulWidget {
  final ThemeNotifier themeNotifier;

  const MainNavigationScaffold({
    super.key,
    required this.themeNotifier,z
  });

  @override
  State<MainNavigationScaffold> createState() => _MainNavigationScaffoldState();
}

class _MainNavigationScaffoldState extends State<MainNavigationScaffold> {
  int _currentIndex = 0;
  List<Ticket> _tickets = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitialTickets();
    widget.themeNotifier.addListener(_onStateChange);
  }

  @override
  void dispose() {
    widget.themeNotifier.removeListener(_onStateChange);
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) setState(() {});
  }

  Future<void> _loadInitialTickets() async {
    setState(() => _isLoading = true);
    final tickets = await TicketService.fetchInitialTickets();
    setState(() {
      _tickets = tickets;
      _isLoading = false;
    });
  }

  void _handleUpdateTicket(Ticket updatedTicket) {
    setState(() {
      final index = _tickets.indexWhere((t) => t.id == updatedTicket.id);
      if (index != -1) {
        _tickets[index] = updatedTicket;
      }
    });
    TicketService.saveTicketsToLocal(_tickets);
  }

  void _handleDeleteTicket(int ticketId) async {
    await TicketService.deleteTicket(ticketId);
    setState(() {
      _tickets.removeWhere((t) => t.id == ticketId);
    });
    await TicketService.saveTicketsToLocal(_tickets);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tiket berhasil dihapus!'),
        ),
      );
    }
  }

  void _handleTicketCreated(Ticket newTicket) {
    setState(() {
      _tickets.insert(0, newTicket);
      _currentIndex = 0;
    });
    TicketService.saveTicketsToLocal(_tickets);
  }

  @override
  Widget build(BuildContext context) {
    final isGenap = AppConfig.isEvenNim;
    final nimSuffix = isGenap ? ' - ${AppConfig.nim}' : '';

    String pageTitle;
    switch (_currentIndex) {
      case 0:
        pageTitle = 'Tiket IT Support$nimSuffix';
        break;
      case 1:
        pageTitle = 'Buat Laporan Tiket Baru$nimSuffix';
        break;
      case 2:
      default:
        pageTitle = 'Ringkasan Status & Pengaturan$nimSuffix';
        break;
    }

    final pages = [
      TicketListPage(
        tickets: _tickets,
        isLoading: _isLoading,
        themeNotifier: widget.themeNotifier,
        onUpdateTicket: _handleUpdateTicket,
        onDeleteTicket: _handleDeleteTicket,
        onRefresh: _loadInitialTickets,
      ),
      CreateTicketPage(
        onTicketCreated: _handleTicketCreated,
      ),
      SummarySettingsPage(
        tickets: _tickets,
        themeNotifier: widget.themeNotifier,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          pageTitle,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: Icon(
              widget.themeNotifier.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
            tooltip: 'Mode Gelap',
            onPressed: () => widget.themeNotifier.toggleTheme(),
          ),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number_outlined),
            activeIcon: Icon(Icons.confirmation_number_rounded),
            label: 'Tiket',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline_rounded),
            activeIcon: Icon(Icons.add_circle_rounded),
            label: 'Buat Laporan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics_outlined),
            activeIcon: Icon(Icons.analytics_rounded),
            label: 'Ringkasan',
          ),
        ],
      ),
    );
  }
}
