import 'package:flutter/material.dart';
import 'package:myapp/BottomNavigationUygulamasi/categories_view.dart';
import 'package:myapp/BottomNavigationUygulamasi/products_view.dart';
import 'package:myapp/BottomNavigationUygulamasi/settings_view.dart';

void main() => runApp(const MainLayoutViewApp());

class MainLayoutViewApp extends StatelessWidget {
  const MainLayoutViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: MainLayoutView());
  }
}

class MainLayoutView extends StatefulWidget {
  const MainLayoutView({super.key});

  @override
  State<MainLayoutView> createState() => _MainLayoutViewState();
}

class _MainLayoutViewState extends State<MainLayoutView> {
  int selectedIndex = 0;

  static const List<String> widgetTitles = <String>[
    'Products',
    'Categories',
    'Settings',
  ];

  static const List<Widget> widgetOptions = <Widget>[
    ProductsView(),
    CategoriesView(),
    SettingsView(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widgetTitles[selectedIndex])),
      body: Center(child: widgetOptions[selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Ürünler',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'Kategoriler',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Ayarlar'),
        ],
        currentIndex: selectedIndex,
        selectedItemColor: Colors.blueAccent[400],
        unselectedItemColor: Colors.red,
        onTap: _onItemTapped,
      ),
    );
  }
}
