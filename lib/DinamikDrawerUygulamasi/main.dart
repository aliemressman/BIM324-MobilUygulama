import 'package:flutter/material.dart';
import 'package:myapp/DinamikDrawerUygulamasi/login_page.dart';
import 'package:myapp/ayarlar.dart';
import 'package:myapp/giris.dart';
import 'package:myapp/homepage.dart';
import 'package:myapp/login.dart';

void main() {
  runApp(const DinamikDrawerApp());
}

class DinamikDrawerApp extends StatelessWidget {
  const DinamikDrawerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dinamik Drawer Uygulaması',
      theme: ThemeData(
        primarySwatch: Colors.yellow,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
      routes: {
        '/': (context) => Homepage(),
        '/giris': (context) => Giris(),
        '/ayarlar': (context) => Ayarlar(baslik: "Ayarlar Sayfasi"),
        '/login': (context) => Login(),
        '/login_page': (context) => const LoginPage(),
      },
    );
  }
}
