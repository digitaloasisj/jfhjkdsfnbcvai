import 'dart:async';
import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onNearby;
  final VoidCallback onOpenVerifikasi;
  const HomeScreen({super.key, required this.onNearby, required this.onOpenVerifikasi});

  @override
  Widget build(BuildContext context) {
    final nearbyCount = alumniList.where((a) => a.id != 1 && a.jarak <= 5).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Welcome card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.brand, AppColors.brandBlue],
            ),
          ),
          child: Row(
            children: [
              const PhotoAvatar(meNama, 1, size: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(meNama, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    const SizedBox(height: 2),
                    Text(
                      '$meProdi • Angkatan $meAngkatan',
                      style: const TextStyle(fontSize: 12, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Status verifikasi card (clickable)
        _TapCard(
          onTap: onOpenVerifikasi,
          child: Row(
            children: [
              _IconChip(bg: AppColors.brandSoft, child: const Text('📋', style: TextStyle(fontSize: 18))),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Status Verifikasi', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    SizedBox(height: 2),
                    Text('Dokumen kamu sedang ditinjau admin', style: TextStyle(fontSize: 11, color: AppColors.muted)),
                  ],
                ),
              ),
              const StatusPill('Menunggu'),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right, color: Color(0xFFD1D5DB)),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Nearby shortcut card
        _TapCard(
          onTap: onNearby,
          gradient: const LinearGradient(colors: [AppColors.brandBlueSoft, Colors.white]),
          border: Border.all(color: AppColors.brandBlue.withOpacity(0.4)),
          child: Row(
            children: [
              _IconChip(bg: AppColors.brandBlue, child: const Text('📍', style: TextStyle(fontSize: 18))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Alumni di Sekitarmu', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    const SizedBox(height: 2),
                    Text(
                      '$nearbyCount alumni dalam radius 5 km dari $myLocationArea',
                      style: const TextStyle(fontSize: 11, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Color(0xFFD1D5DB)),
            ],
          ),
        ),
        const SizedBox(height: 16),

        const EventSlider(),
        const SizedBox(height: 16),

        const Text('Pengumuman', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 8),
        for (final p in pengumumanList) ...[
          CardBox(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.judul, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 4),
                Text(p.isi, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _IconChip extends StatelessWidget {
  final Color bg;
  final Widget child;
  const _IconChip({required this.bg, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: child,
    );
  }
}

class _TapCard extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  final Gradient? gradient;
  final BoxBorder? border;
  const _TapCard({required this.onTap, required this.child, this.gradient, this.border});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: gradient == null ? Colors.white : null,
          gradient: gradient,
          border: border,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 4)),
          ],
        ),
        child: child,
      ),
    );
  }
}

class EventSlider extends StatefulWidget {
  const EventSlider({super.key});

  @override
  State<EventSlider> createState() => _EventSliderState();
}

class _EventSliderState extends State<EventSlider> {
  final _ctrl = PageController();
  int _idx = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 3500), (_) {
      if (!mounted || !_ctrl.hasClients) return;
      final next = (_idx + 1) % eventSlides.length;
      _ctrl.animateToPage(next, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CardBox(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Event Terdekat', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Pill('Baru', color: PillColor.yellow),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 144,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _ctrl,
                    onPageChanged: (i) => setState(() => _idx = i),
                    itemCount: eventSlides.length,
                    itemBuilder: (_, i) {
                      final s = eventSlides[i];
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            s.img,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(color: AppColors.brandSoft),
                            loadingBuilder: (_, child, prog) =>
                                prog == null ? child : Container(color: AppColors.brandSoft),
                          ),
                          const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [Color(0xBF000000), Color(0x1A000000), Colors.transparent],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 12,
                            right: 12,
                            bottom: 12,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(s.judul, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                                const SizedBox(height: 2),
                                Text('📅 ${s.tanggal} • 📍 ${s.lokasi}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Row(
                      children: [
                        for (int i = 0; i < eventSlides.length; i++)
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.only(left: 4),
                            width: i == _idx ? 16 : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: i == _idx ? AppColors.brand : Colors.white70,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
