import 'package:flutter/material.dart';
import '../constant.dart';
import '../models/ticket.dart';
import '../theme_notifier.dart';

class SummarySettingsPage extends StatelessWidget {
  final List<Ticket> tickets;
  final ThemeNotifier themeNotifier;

  const SummarySettingsPage({
    super.key,
    required this.tickets,
    required this.themeNotifier,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final openCount = tickets.where((t) => t.status == 'Open').length;
    final inProgressCount = tickets.where((t) => t.status == 'In Progress').length;
    final resolvedCount = tickets.where((t) => t.status == 'Resolved').length;
    final totalCount = tickets.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Report Summary Header
          Text(
            'Ringkasan Laporan',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
          ),
          const SizedBox(height: 16),

          // Recap Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _buildStatCard(
                context,
                title: 'Total Tiket',
                count: totalCount,
                color: colorScheme.primary,
                icon: Icons.confirmation_number_rounded,
              ),
              _buildStatCard(
                context,
                title: 'Terbuka (Open)',
                count: openCount,
                color: Colors.blue,
                icon: Icons.lock_open_rounded,
              ),
              _buildStatCard(
                context,
                title: 'Dalam Proses',
                count: inProgressCount,
                color: Colors.orange,
                icon: Icons.pending_actions_rounded,
              ),
              _buildStatCard(
                context,
                title: 'Selesai (Resolved)',
                count: resolvedCount,
                color: Colors.green,
                icon: Icons.check_circle_rounded,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Settings Section
          Text(
            'Pengaturan Tema',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),

          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // Dark Mode Switch
                ListTile(
                  leading: const Icon(Icons.dark_mode_rounded),
                  title: const Text('Mode Gelap (Dark Mode)'),
                  trailing: Switch(
                    value: themeNotifier.isDarkMode,
                    onChanged: (_) => themeNotifier.toggleTheme(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Reporter Profile
          Text(
            'Profil Pelapor',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),

          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildProfileRow(
                    context,
                    label: 'Nama Mahasiswa',
                    value: AppConfig.studentName,
                  ),
                  const Divider(),
                  _buildProfileRow(
                    context,
                    label: 'NIM',
                    value: '${AppConfig.nim} (${AppConfig.isEvenNim ? "Genap" : "Ganjil"})',
                  ),
                  const Divider(),
                  _buildProfileRow(
                    context,
                    label: 'Kelas',
                    value: AppConfig.studentClass,
                  ),
                  const Divider(),
                  _buildProfileRow(
                    context,
                    label: 'Kategori NIM',
                    value: AppConfig.categoryNim,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required int count,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '$count',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileRow(BuildContext context,
      {required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
