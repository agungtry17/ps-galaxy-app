import 'package:flutter/material.dart';
import 'login.dart';
import 'beranda.dart';
import 'profil.dart';
import 'data.dart';
import 'pengaturan.dart';

void main() {
  runApp(GalaxyApp());
}

class GalaxyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PS Galaxy App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF1A237E),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: Color(0xFFFFC107),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1A237E),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/beranda': (context) => BerandaPage(),
        '/profil': (context) => ProfilPage(),
        '/data': (context) => DataPage(),
        '/pengaturan': (context) => PengaturanPage(),
      },
    );
  }
}
