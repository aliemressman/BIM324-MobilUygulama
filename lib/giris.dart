import 'package:flutter/material.dart';

class Giris extends StatelessWidget {
  Giris({super.key});

  final TextEditingController kullaniciAdiController =
      TextEditingController(); // Kullanici adi kontrolcusu
  final TextEditingController parolaController =
      TextEditingController(); // Parola kontrolcusu

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login sayfasi")),
      body: Column(
        children: [
          TextField(
            controller: kullaniciAdiController,
            decoration: InputDecoration(labelText: "Kullanici Adi"),
          ),
          TextField(
            controller: parolaController,
            obscureText: true,
            decoration: InputDecoration(labelText: "Parola"),
          ),
          ElevatedButton(
            onPressed: () => {Navigator.pushNamed(context, '/login_page')},
            child: Text("Ayarlar sayfasina git"),
          ),
        ],
      ),
    );
  }
}
