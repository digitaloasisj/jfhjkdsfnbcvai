import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';

class VerifikasiScreen extends StatefulWidget {
  const VerifikasiScreen({super.key});

  @override
  State<VerifikasiScreen> createState() => _VerifikasiScreenState();
}

class _VerifikasiScreenState extends State<VerifikasiScreen> {
  String _tab = 'proses';

  static const _timeline = [
    {'label': 'Upload Dokumen', 'state': 'done'},
    {'label': 'Review Admin', 'state': 'current'},
    {'label': 'Approve / Reject', 'state': 'todo'},
    {'label': 'Selesai', 'state': 'todo'},
  ];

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
            Text('Verifikasi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(child: _tabButton('Sedang Proses', 'proses')),
              const SizedBox(width: 8),
              Expanded(child: _tabButton('Contoh Ditolak', 'ditolak')),
            ],
          ),
          const SizedBox(height: 12),
          if (_tab == 'proses') ..._buildProses() else _buildDitolak(),
        ],
      ),
    );
  }

  List<Widget> _buildProses() {
    return [
      CardBox(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Status Verifikasi', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            StatusPill('Menunggu'),
          ],
        ),
      ),
      const SizedBox(height: 12),
      CardBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Dokumen Diunggah', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DottedBox(
              child: Row(
                children: [
                  const Text('📄', style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ijazah_Rizky.pdf', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                        Text('Diunggah 2 hari lalu', style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
                      ],
                    ),
                  ),
                  const Pill('Terkirim', color: PillColor.blue),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.brandBlue,
                  side: const BorderSide(color: AppColors.brandBlue),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('+ Unggah Dokumen Lain', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      CardBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Alur Verifikasi', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            for (int i = 0; i < _timeline.length; i++) _timelineRow(i),
          ],
        ),
      ),
    ];
  }

  Widget _timelineRow(int i) {
    final step = _timeline[i];
    final state = step['state'];
    final done = state == 'done' || state == 'current';
    final current = state == 'current';
    final isLast = i == _timeline.length - 1;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: done ? AppColors.brand : const Color(0xFFE5E7EB),
                  shape: BoxShape.circle,
                  border: current ? Border.all(color: AppColors.brandSoft, width: 4) : null,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2, color: done ? AppColors.brand : const Color(0xFFE5E7EB)),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step['label']!,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: current ? FontWeight.bold : FontWeight.normal,
                    color: done ? AppColors.ink : const Color(0xFF9CA3AF),
                  ),
                ),
                if (current)
                  const Text('Sedang diproses admin', style: TextStyle(fontSize: 11, color: Color(0xFF854D0E))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDitolak() {
    return CardBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Status Verifikasi', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              StatusPill('Ditolak'),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFFEE2E2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Alasan Penolakan:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFFB91C1C))),
                SizedBox(height: 4),
                Text(
                  'Foto ijazah buram / tidak terbaca. Mohon unggah ulang dengan resolusi yang lebih jelas.',
                  style: TextStyle(fontSize: 12, color: Color(0xFFDC2626)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.brand,
                foregroundColor: AppColors.ink,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Unggah Ulang', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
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

class DottedBox extends StatelessWidget {
  final Widget child;
  const DottedBox({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 2),
      ),
      child: child,
    );
  }
}
