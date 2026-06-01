import 'package:flutter/material.dart';
import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'home.dart';
import 'direktori.dart';
import 'karier.dart';
import 'notifikasi.dart';
import 'profil.dart';
import 'verifikasi.dart';
import 'login.dart';

class AlumniShell extends StatefulWidget {
  const AlumniShell({super.key});

  @override
  State<AlumniShell> createState() => _AlumniShellState();
}

class _AlumniShellState extends State<AlumniShell> {
  int _index = 0;
  String _dirInitial = 'semua';
  Key _dirKey = UniqueKey();

  static const _titles = ['Beranda', 'Direktori Alumni', 'Job Connection', 'Profil Saya'];

  void _openVerifikasi() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const VerifikasiScreen()),
    );
  }

  void _openNotif() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const NotifikasiScreen()),
    );
  }

  void _goNearby() {
    setState(() {
      _dirInitial = 'terdekat';
      _dirKey = UniqueKey();
      _index = 1;
    });
  }

  void _onTapNav(int i) {
    setState(() {
      if (i == 1) {
        _dirInitial = 'semua';
        _dirKey = UniqueKey();
      }
      _index = i;
    });
  }

  void _logout() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(onNearby: _goNearby, onOpenVerifikasi: _openVerifikasi),
      DirektoriScreen(key: _dirKey, initialTab: _dirInitial),
      const KarierScreen(),
      ProfilScreen(onLogout: _logout),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        titleSpacing: 16,
        title: Row(
          children: [
            const Logo(size: 28),
            const SizedBox(width: 8),
            Text(
              _titles[_index],
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.ink),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            onPressed: _openNotif,
            icon: Badge(
              backgroundColor: AppColors.brand,
              textColor: AppColors.ink,
              label: Text('${notifList.length}'),
              child: const Icon(Icons.notifications_outlined, size: 24, color: AppColors.ink),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: AppColors.brandBlue,
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              size: 24,
              color: selected ? Colors.white : AppColors.muted,
            );
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 11,
              fontWeight: selected ? FontWeight.bold : FontWeight.w500,
              color: selected ? AppColors.brandBlue : AppColors.muted,
            );
          }),
        ),
        child: NavigationBar(
          height: 64,
          backgroundColor: Colors.white,
          selectedIndex: _index,
          onDestinationSelected: _onTapNav,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
            NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'Direktori'),
            NavigationDestination(icon: Icon(Icons.work_outline), selectedIcon: Icon(Icons.work), label: 'Karier'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}
