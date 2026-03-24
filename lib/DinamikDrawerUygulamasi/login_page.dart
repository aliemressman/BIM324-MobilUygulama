import 'package:flutter/material.dart';
import 'dinamik_drawer.dart';
import 'drawer_item.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController urlController = TextEditingController();

  final List<DrawerItem> menuItems = [];

  void add() {
    if (nameController.text.isNotEmpty && urlController.text.isNotEmpty) {
      setState(() {
        menuItems.add(DrawerItem(name: nameController.text, url: urlController.text));
      });

      nameController.clear();
      urlController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Menüye eklendi'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lütfen tüm alanları doldurun.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gelişmiş Dinamik Menü")),
      drawer: DinamikDrawer(items: menuItems),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: "Bağlantı Görünen Adı",
                icon: Icon(Icons.label),
              ),
              controller: nameController,
            ),
            const SizedBox(height: 10),
            TextField(
              decoration: const InputDecoration(
                labelText: "Bağlantı Yolu (Route/URL)",
                icon: Icon(Icons.link),
              ),
              controller: urlController,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: add, child: const Text("Drawer'a Ekle")),
          ],
        ),
      ),
    );
  }
}
