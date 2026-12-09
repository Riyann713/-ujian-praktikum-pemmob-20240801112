import 'package:flutter/material.dart';
import '../providers/app_provider.dart';

class SummarySettingsScreen extends StatelessWidget {
  final AppProvider provider;

  const SummarySettingsScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(provider.tr('summary')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              provider.tr('summary'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    title: provider.tr('totalTasks'),
                    value: '${provider.totalCount}',
                    color: Colors.blue,
                    icon: Icons.list_alt,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatCard(
                    title: provider.tr('completedTasks'),
                    value: '${provider.completedCount}',
                    color: Colors.green,
                    icon: Icons.check_circle_outline,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildStatCard(
                    title: provider.tr('pendingTasks'),
                    value: '${provider.pendingCount}',
                    color: Colors.orange,
                    icon: Icons.pending_actions,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              provider.tr('settings'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text(provider.tr('darkMode')),
                    subtitle: Text(provider.isDarkMode ? provider.tr('darkMode') : provider.tr('lightMode')),
                    secondary: Icon(
                      provider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                      color: Colors.indigo,
                    ),
                    value: provider.isDarkMode,
                    onChanged: (_) => provider.toggleTheme(),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.language, color: Colors.indigo),
                    title: Text(provider.tr('language')),
                    subtitle: Text(provider.languageCode == 'id' ? 'Bahasa Indonesia (ID)' : 'English (EN)'),
                    trailing: SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'id', label: Text('ID')),
                        ButtonSegment(value: 'en', label: Text('EN')),
                      ],
                      selected: {provider.languageCode},
                      onSelectionChanged: (Set<String> newSelection) {
                        provider.setLanguage(newSelection.first);
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              provider.tr('studentProfile'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Colors.indigo,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                      title: const Text('Mahasiswa Praktikum'),
                      subtitle: Text('NIM: ${provider.nim}'),
                    ),
                    const Divider(height: 16),
                    _buildProfileRow('NIM', provider.nim),
                    const SizedBox(height: 8),
                    _buildProfileRow('Kategori NIM', 'NIM GENAP (Akhir 2)'),
                    const SizedBox(height: 8),
                    _buildProfileRow('Paket Soal', 'Paket 3 - Simple Task Manager'),
                    const SizedBox(height: 8),
                    _buildProfileRow('Layout Grid', 'GridView (2 Kolom)'),
                    const SizedBox(height: 8),
                    _buildProfileRow('Warna Utama', 'Indigo / Blue'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
