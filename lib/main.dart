import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/login.dart';

void main() => runApp(const AlumniPolbanApp());

class AlumniPolbanApp extends StatelessWidget {
  const AlumniPolbanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ikatan Keluarga Alumni POLBAN',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const LoginScreen(),
    );
  }
}
