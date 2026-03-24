import 'package:flutter/material.dart';
//import 'package:myapp/BottomNavigationUygulamasi/categories_view.dart';
import 'package:myapp/BottomNavigationUygulamasi/main_layout_view.dart';
/*import 'package:myapp/DinamikDrawerUygulamasi/login_page.dart';
import 'package:myapp/giris.dart';
import 'package:myapp/homepage.dart';
import 'package:myapp/ayarlar.dart';
import 'package:myapp/login.dart';*/

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BottomNavigationBar',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const MainLayoutView(),
      /*initialRoute: "/",
      routes: {
        '/': (context) => Homepage(),
        '/giris': (context) => Giris(),
        '/ayarlar': (context) => Ayarlar(baslik: "Ayarlar Sayfasi",),
        '/login' : (context) => Login(),
        '/login_page' : (context) => LoginPage(),
      },*/
    );
  }
}
