import 'package:flutter/material.dart';
import 'drawer_item.dart';

class DinamikDrawer extends StatelessWidget {
  final List<DrawerItem> items;

  const DinamikDrawer({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              'Menü',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          for (var item in items)
            ListTile(
              title: Text(item.name),
              subtitle: Text(item.url),
              leading: const Icon(Icons.link),
            ),
        ],
      ),
    );
  }
}
