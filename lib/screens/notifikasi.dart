import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class NotifikasiScreen extends StatelessWidget {
  const NotifikasiScreen({super.key});

  static const _icons = {
    'verifikasi': '✅',
    'lowongan': '💼',
    'event': '📅',
    'kontak': '👤',
    'nearby': '📍',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        foregroundColor: AppColors.ink,
        title: Row(
          children: const [
            Logo(size: 28),
            SizedBox(width: 8),
            Text('Notifikasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
        for (final n in notifList) ...[
          CardBox(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_icons[n.tipe] ?? '🔔', style: const TextStyle(fontSize: 18)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(n.teks, style: const TextStyle(fontSize: 13)),
                      const SizedBox(height: 2),
                      Text(n.waktu, style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        ],
      ),
    );
  }
}
