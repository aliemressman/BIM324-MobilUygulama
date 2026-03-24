import 'package:flutter/material.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});
  Widget build(BuildContext context) {
    final List<String> kategoriler = [
      "Elektronik",
      "Giyim",
      "Ev & Yaşam",
      "Spor",
      "Kitap",
      "Hobi",
    ];
    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
        ),
        itemCount: kategoriler.length,
        itemBuilder: (context, index) => Container(
          decoration: BoxDecoration(
            color: Colors.blueGrey[50],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              kategoriler[index],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
