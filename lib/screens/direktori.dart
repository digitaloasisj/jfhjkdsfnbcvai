import 'package:flutter/material.dart';
import '../data.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';

class DirektoriScreen extends StatefulWidget {
  final String initialTab;
  const DirektoriScreen({super.key, this.initialTab = 'semua'});

  @override
  State<DirektoriScreen> createState() => _DirektoriScreenState();
}

class _DirektoriScreenState extends State<DirektoriScreen> {
  late String _tab = widget.initialTab;
  String _q = '';
  String _fJur = '';
  String _fAng = '';
  String _fKota = '';
  int _radius = 10;

  List<Alumni> get _hasil => alumniList.where((a) {
        if (a.id == 1) return false;
        final okQ = _q.isEmpty || a.nama.toLowerCase().contains(_q.toLowerCase());
        final okJur = _fJur.isEmpty || a.prodi == _fJur;
        final okAng = _fAng.isEmpty || a.angkatan.toString() == _fAng;
        final okKota = _fKota.isEmpty || a.kota == _fKota;
        return okQ && okJur && okAng && okKota;
      }).toList();

  List<Alumni> get _nearby {
    final list = alumniList.where((a) => a.id != 1 && a.jarak <= _radius).toList()
      ..sort((x, y) => x.jarak.compareTo(y.jarak));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final angkatanList = alumniList.map((a) => a.angkatan).toSet().toList()..sort();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(child: _tabButton('Semua', 'semua')),
            const SizedBox(width: 8),
            Expanded(child: _tabButton('📍 Terdekat', 'terdekat')),
          ],
        ),
        const SizedBox(height: 12),
        if (_tab == 'semua')
          ..._buildSemua(angkatanList)
        else
          ..._buildTerdekat(),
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
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.ink : AppColors.muted,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSemua(List<int> angkatanList) {
    final hasil = _hasil;
    return [
      TextField(
        onChanged: (v) => setState(() => _q = v),
        decoration: InputDecoration(
          hintText: '🔍 Cari nama alumni...',
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.brand),
          ),
        ),
      ),
      const SizedBox(height: 10),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _dropdown(_fJur, ['', ...jurusanList], (v) => setState(() => _fJur = v), 'Semua Jurusan'),
            const SizedBox(width: 8),
            _dropdown(_fAng, ['', ...angkatanList.map((e) => e.toString())], (v) => setState(() => _fAng = v), 'Angkatan'),
            const SizedBox(width: 8),
            _dropdown(_fKota, ['', ...kotaList], (v) => setState(() => _fKota = v), 'Kota'),
          ],
        ),
      ),
      const SizedBox(height: 10),
      Text('${hasil.length} alumni ditemukan', style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
      const SizedBox(height: 8),
      if (hasil.isEmpty)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 32),
          child: Center(child: Text('Tidak ada hasil.', style: TextStyle(color: AppColors.muted))),
        )
      else
        for (final a in hasil) ...[AlumniListCard(a), const SizedBox(height: 8)],
    ];
  }

  List<Widget> _buildTerdekat() {
    final nearby = _nearby;
    return [
      CardBox(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const Text('📍', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Lokasimu', style: TextStyle(fontSize: 11, color: Color(0xFF9CA3AF))),
                  Text('$myLocationArea, $myLocationKota', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const Text('Perbarui', style: TextStyle(fontSize: 12, color: AppColors.brandBlue, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
      const SizedBox(height: 10),
      _NearbyMap(list: nearby),
      const SizedBox(height: 10),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final r in radiusOpts) ...[
              _radiusChip(r),
              const SizedBox(width: 8),
            ],
          ],
        ),
      ),
      const SizedBox(height: 10),
      Text('${nearby.length} alumni dalam radius $_radius km', style: const TextStyle(fontSize: 12, color: Color(0xFF9CA3AF))),
      const SizedBox(height: 8),
      if (nearby.isEmpty)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 32),
          child: Center(child: Text('Belum ada alumni dalam radius ini. Coba perbesar radius.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted))),
        )
      else
        for (final a in nearby) ...[AlumniListCard(a, highlightDist: true), const SizedBox(height: 8)],
    ];
  }

  Widget _radiusChip(int r) {
    final active = _radius == r;
    return GestureDetector(
      onTap: () => setState(() => _radius = r),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? AppColors.brand : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: active ? null : Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Text(
          '≤ $r km',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.ink : AppColors.muted,
          ),
        ),
      ),
    );
  }

  Widget _dropdown(String value, List<String> opts, ValueChanged<String> onChanged, String placeholder) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isDense: true,
          style: const TextStyle(fontSize: 12, color: AppColors.ink),
          items: opts
              .map((o) => DropdownMenuItem(value: o, child: Text(o.isEmpty ? placeholder : o)))
              .toList(),
          onChanged: (v) => onChanged(v ?? ''),
        ),
      ),
    );
  }
}

class _NearbyMap extends StatelessWidget {
  final List<Alumni> list;
  const _NearbyMap({required this.list});

  static const _aligns = [
    Alignment(-0.5, -0.5),
    Alignment(0.4, -0.25),
    Alignment(-0.45, 0.4),
    Alignment(0.5, 0.2),
    Alignment(0.05, 0.55),
    Alignment(0.0, -0.55),
  ];

  @override
  Widget build(BuildContext context) {
    final pins = list.take(6).toList();
    return Container(
      height: 176,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEFEFEF)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFDF5), AppColors.brandSoft],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Center(
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.brand.withOpacity(0.08),
                  border: Border.all(color: AppColors.brand.withOpacity(0.5), width: 2),
                ),
              ),
            ),
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.brand.withOpacity(0.3)),
                ),
              ),
            ),
            for (int i = 0; i < pins.length; i++)
              Align(
                alignment: _aligns[i],
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PhotoAvatar(pins[i].nama, pins[i].id, size: 26),
                    const SizedBox(height: 2),
                    _label('${pins[i].jarak.toStringAsFixed(1)}km'),
                  ],
                ),
              ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.brandBlue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 4)],
                    ),
                  ),
                  const SizedBox(height: 2),
                  _label('Kamu', bold: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String t, {bool bold = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        t,
        style: TextStyle(fontSize: bold ? 9 : 8, fontWeight: FontWeight.bold, color: AppColors.ink),
      ),
    );
  }
}
