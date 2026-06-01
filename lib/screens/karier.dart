import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class KarierScreen extends StatefulWidget {
  const KarierScreen({super.key});

  @override
  State<KarierScreen> createState() => _KarierScreenState();
}

class _KarierScreenState extends State<KarierScreen> {
  String _tab = 'lowongan';
  final Map<int, String> _lamar = {};

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(child: _tabButton('Lowongan', 'lowongan')),
            const SizedBox(width: 8),
            Expanded(child: _tabButton('Lamaran Saya', 'lamaran')),
          ],
        ),
        const SizedBox(height: 12),
        if (_tab == 'lowongan')
          for (final l in lowonganList) ...[
            CardBox(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l.judul, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            Text(l.perusahaan, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                            Text('📍 ${l.lokasi}', style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
                          ],
                        ),
                      ),
                      if (l.cocok) const Pill('Sesuai jurusanmu', color: PillColor.yellow),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Pill(l.tag, color: PillColor.gray),
                      _lamar.containsKey(l.id)
                          ? Text('✓ ${_lamar[l.id]}', style: const TextStyle(fontSize: 12, color: Color(0xFF16A34A), fontWeight: FontWeight.w600))
                          : ElevatedButton(
                              onPressed: () => setState(() => _lamar[l.id] = 'Dilamar'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.brand,
                                foregroundColor: AppColors.ink,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Lamar', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                            ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ]
        else ...[
          for (final a in myApps) ...[
            CardBox(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.judul, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                        Text(a.perusahaan, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                      ],
                    ),
                  ),
                  StatusPill(a.status),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.brandBlueSoft, borderRadius: BorderRadius.circular(12)),
            child: const Text(
              'Alur: Dilamar → Diproses → Interview → Diterima',
              style: TextStyle(fontSize: 11, color: AppColors.brandBlue, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ],
    );
  }

  Widget _tabButton(String label, String value) {
    final active = _tab == value;
    return GestureDetector(
      onTap: () => setState(() => _tab = value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.brand : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: active ? AppColors.ink : AppColors.muted),
        ),
      ),
    );
  }
}
