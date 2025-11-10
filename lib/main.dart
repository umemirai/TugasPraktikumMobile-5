import 'package:flutter/material.dart';
import 'package:pertemuan5/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Navigasi Flutter",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> products = [
      'LAPTOP',
      'HP',
      'TV',
      'TABLET',
      'PC',
      'SMARTWATCH', // 🔹 produk baru
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("DAFTAR PRODUK"),
        backgroundColor: Colors.lightGreen,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(itemTitle: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
