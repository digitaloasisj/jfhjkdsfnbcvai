import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class ProfilScreen extends StatefulWidget {
  final VoidCallback onLogout;
  const ProfilScreen({super.key, required this.onLogout});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  bool _shareLoc = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Identity card
        CardBox(
          child: Column(
            children: [
              const PhotoAvatar(meNama, 1, size: 72),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(meNama, style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(width: 8),
                  Pill('✓', color: PillColor.green),
                ],
              ),
              const Text(meProdi, style: TextStyle(fontSize: 12, color: AppColors.muted)),
              const Text('Angkatan $meAngkatan • Lulus $meLulus', style: TextStyle(fontSize: 12, color: AppColors.muted)),
              const SizedBox(height: 4),
              const Text(meKerja, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.brandBlue,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Edit Data', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Completeness
        CardBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Kelengkapan Profil', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                  Text('$meKelengkapan%', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.brandBlue)),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: meKelengkapan / 100,
                  minHeight: 8,
                  backgroundColor: const Color(0xFFF3F4F6),
                  valueColor: const AlwaysStoppedAnimation(AppColors.brand),
                ),
              ),
              const SizedBox(height: 8),
              const Text('Lengkapi data pekerjaan & foto untuk 100%.', style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Nearby visibility toggle
        CardBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('📍', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tampilkan di Nearby', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                        Text('$myLocationArea, $myLocationKota', style: TextStyle(fontSize: 11, color: AppColors.muted)),
                      ],
                    ),
                  ),
                  Switch(
                    value: _shareLoc,
                    activeColor: Colors.white,
                    activeTrackColor: AppColors.brand,
                    onChanged: (v) => setState(() => _shareLoc = v),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                _shareLoc
                    ? 'Alumni lain bisa menemukanmu di pencarian Terdekat.'
                    : 'Kamu disembunyikan dari pencarian Alumni Terdekat.',
                style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Digital member card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppColors.brandBlue, borderRadius: BorderRadius.circular(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('KARTU ANGGOTA DIGITAL', style: TextStyle(fontSize: 11, color: Colors.white60)),
                      Text('Ikatan Keluarga Alumni POLBAN', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
                    ],
                  ),
                  Logo(size: 32),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const QrPlaceholder(size: 84),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(meNama, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      Text(meProdi, style: TextStyle(fontSize: 12, color: Colors.white70)),
                      Text('No. $meNomor', style: TextStyle(fontSize: 12, color: Colors.white70)),
                      SizedBox(height: 4),
                      Text('Lulus $meLulus', style: TextStyle(fontSize: 12, color: Colors.white70)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Logout
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: widget.onLogout,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFB91C1C),
              side: const BorderSide(color: Color(0xFFFCA5A5)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.logout, size: 18),
            label: const Text('Keluar', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
