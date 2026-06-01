import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';

String initialsOf(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  final letters = parts.take(2).map((w) => w.isNotEmpty ? w[0] : '').join();
  return letters.toUpperCase();
}

class InitialsAvatar extends StatelessWidget {
  final String name;
  final double size;
  const InitialsAvatar(this.name, {super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.brandSoft,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.brand, width: 2),
      ),
      child: Text(
        initialsOf(name),
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.ink,
          fontSize: size * 0.36,
        ),
      ),
    );
  }
}

class PhotoAvatar extends StatelessWidget {
  final String name;
  final int seed;
  final double size;
  const PhotoAvatar(this.name, this.seed, {super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final idx = (seed - 1) % 12 + 1;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 4)],
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/avatars/a$idx.jpg',
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => InitialsAvatar(name, size: size),
        ),
      ),
    );
  }
}

class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, this.size = 36});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        'assets/logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: AppColors.brand, shape: BoxShape.circle),
          child: Text(
            'IKA',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Colors.white,
              fontSize: size * 0.32,
            ),
          ),
        ),
      ),
    );
  }
}

enum PillColor { green, yellow, red, gray, blue }

class Pill extends StatelessWidget {
  final String text;
  final PillColor color;
  const Pill(this.text, {super.key, this.color = PillColor.green});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    switch (color) {
      case PillColor.green:
        bg = const Color(0xFFDCFCE7);
        fg = const Color(0xFF15803D);
        break;
      case PillColor.yellow:
        bg = AppColors.brandSoft;
        fg = const Color(0xFF854D0E);
        break;
      case PillColor.red:
        bg = const Color(0xFFFEE2E2);
        fg = const Color(0xFFB91C1C);
        break;
      case PillColor.blue:
        bg = const Color(0xFFDBEAFE);
        fg = const Color(0xFF1D4ED8);
        break;
      case PillColor.gray:
        bg = const Color(0xFFF3F4F6);
        fg = const Color(0xFF4B5563);
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Text(
        text,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}

PillColor statusColor(String s) {
  switch (s) {
    case 'Terverifikasi':
    case 'Approved':
    case 'Interview':
      return PillColor.green;
    case 'Menunggu':
    case 'Pending':
    case 'Diproses':
      return PillColor.yellow;
    case 'Ditolak':
      return PillColor.red;
    case 'Dilamar':
      return PillColor.blue;
    default:
      return PillColor.gray;
  }
}

class StatusPill extends StatelessWidget {
  final String status;
  const StatusPill(this.status, {super.key});

  @override
  Widget build(BuildContext context) => Pill(status, color: statusColor(status));
}

class CardBox extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  const CardBox({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: child,
    );
  }
}

class QrPlaceholder extends StatelessWidget {
  final double size;
  const QrPlaceholder({super.key, this.size = 96});

  @override
  Widget build(BuildContext context) {
    const n = 7;
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: n,
          mainAxisSpacing: 2,
          crossAxisSpacing: 2,
        ),
        itemCount: n * n,
        itemBuilder: (_, i) {
          final on = (i * 7 + (i % 3) * 5 + (i % 2)) % 3 == 0;
          return DecoratedBox(
            decoration: BoxDecoration(
              color: on ? AppColors.ink : Colors.transparent,
              borderRadius: BorderRadius.circular(1),
            ),
          );
        },
      ),
    );
  }
}

class AddContactButton extends StatefulWidget {
  const AddContactButton({super.key});

  @override
  State<AddContactButton> createState() => _AddContactButtonState();
}

class _AddContactButtonState extends State<AddContactButton> {
  bool _added = false;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () => setState(() => _added = !_added),
      style: TextButton.styleFrom(
        backgroundColor: _added ? const Color(0xFFDCFCE7) : AppColors.brandBlueSoft,
        foregroundColor: _added ? const Color(0xFF15803D) : AppColors.brandBlue,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon: Icon(_added ? Icons.check : Icons.person_add_alt_1, size: 14),
      label: Text(
        _added ? 'Tersimpan' : 'Tambah Kontak',
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class AlumniListCard extends StatelessWidget {
  final Alumni a;
  final bool highlightDist;
  const AlumniListCard(this.a, {super.key, this.highlightDist = false});

  @override
  Widget build(BuildContext context) {
    return CardBox(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          PhotoAvatar(a.nama, a.id, size: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        a.nama,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                      ),
                    ),
                    if (a.verified) ...[
                      const SizedBox(width: 6),
                      const Pill('✓', color: PillColor.green),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${a.prodi} • ${a.area}, ${a.kota}',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: AppColors.muted),
                ),
                Text(
                  a.kerja,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
                ),
                const SizedBox(height: 2),
                Text(
                  '📍 ${a.jarak.toStringAsFixed(1)} km dari kamu',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: highlightDist ? AppColors.brandBlue : const Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const AddContactButton(),
        ],
      ),
    );
  }
}
