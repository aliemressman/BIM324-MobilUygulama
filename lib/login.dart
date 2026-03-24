import 'package:flutter/material.dart';
import 'package:myapp/menuler/app_drawer.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController kullaniciAdiController = TextEditingController();
  final TextEditingController parolaController = TextEditingController();

  void loginPopUp() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('GİRİS YAPİLDİ'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Kullanıcı Adı: ${kullaniciAdiController.text}'),
              Text('Parola: ${parolaController.text}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () =>{Navigator.pushNamed(context, '/login_page')},
              //Navigator.of(context).pop(),
              child: Text('Tamam'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Sayfası")),
      drawer: AppDrawer(),
      body: Padding(
        padding: EdgeInsets.all(16.00),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: kullaniciAdiController,
              decoration: const InputDecoration(labelText: 'Kullanıcı Adı'),
            ),
            TextField(
              controller: parolaController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Parola'),
            ),
            ElevatedButton(
              onPressed: () => loginPopUp(),
              child: const Text('Giris Yap'),
            ),
          ],
        ),
      ),
    );
  }
}
