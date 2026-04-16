import 'package:flutter/material.dart';

class HomePage3 extends StatelessWidget {
  const HomePage3({super.key});

  // Telefonlar ma'lumotlari bazasi
  final List<Map<String, String>> phones = const [
    {'name': 'iPhone 15 Pro', 'price': '1200 \$', 'image': 'https://img.freepik.com/free-photo/smartphone-balancing-with-pink-background_23-2150271746.jpg'},
    {'name': 'Samsung S24', 'price': '1000 \$', 'image': 'https://img.freepik.com/free-photo/perspective-view-smartphone-device_23-2150763637.jpg'},
    {'name': 'Pixel 8 Pro', 'price': '900 \$', 'image': 'https://img.freepik.com/free-photo/elegant-smartphone-composition_23-2149437106.jpg'},
    {'name': 'Xiaomi 14', 'price': '800 \$', 'image': 'https://img.freepik.com/free-photo/smartphone-with-blank-screen-on-white-background_23-2148405230.jpg'},
    {'name': 'Nothing Phone', 'price': '600 \$', 'image': 'https://img.freepik.com/free-photo/modern-cell-phone-isolated_23-2148416040.jpg'},
    {'name': 'OnePlus 12', 'price': '850 \$', 'image': 'https://img.freepik.com/free-photo/phone-screen-with-abstract-gradient-background_23-2149141634.jpg'},
    {'name': 'iPhone 15 Pro', 'price': '1200 \$', 'image': 'https://img.freepik.com/free-photo/smartphone-balancing-with-pink-background_23-2150271746.jpg'},
    {'name': 'Samsung S24', 'price': '1000 \$', 'image': 'https://img.freepik.com/free-photo/perspective-view-smartphone-device_23-2150763637.jpg'},
    {'name': 'Pixel 8 Pro', 'price': '900 \$', 'image': 'https://img.freepik.com/free-photo/elegant-smartphone-composition_23-2149437106.jpg'},
    {'name': 'Xiaomi 14', 'price': '800 \$', 'image': 'https://img.freepik.com/free-photo/smartphone-with-blank-screen-on-white-background_23-2148405230.jpg'},
    {'name': 'Nothing Phone', 'price': '600 \$', 'image': 'https://img.freepik.com/free-photo/modern-cell-phone-isolated_23-2148416040.jpg'},
    {'name': 'OnePlus 12', 'price': '850 \$', 'image': 'https://img.freepik.com/free-photo/phone-screen-with-abstract-gradient-background_23-2149141634.jpg'},
    {'name': 'iPhone 15 Pro', 'price': '1200 \$', 'image': 'https://img.freepik.com/free-photo/smartphone-balancing-with-pink-background_23-2150271746.jpg'},
    {'name': 'Samsung S24', 'price': '1000 \$', 'image': 'https://img.freepik.com/free-photo/perspective-view-smartphone-device_23-2150763637.jpg'},
    {'name': 'Pixel 8 Pro', 'price': '900 \$', 'image': 'https://img.freepik.com/free-photo/elegant-smartphone-composition_23-2149437106.jpg'},
    {'name': 'Xiaomi 14', 'price': '800 \$', 'image': 'https://img.freepik.com/free-photo/smartphone-with-blank-screen-on-white-background_23-2148405230.jpg'},
    {'name': 'Nothing Phone', 'price': '600 \$', 'image': 'https://img.freepik.com/free-photo/modern-cell-phone-isolated_23-2148416040.jpg'},
    {'name': 'OnePlus 12', 'price': '850 \$', 'image': 'https://img.freepik.com/free-photo/phone-screen-with-abstract-gradient-background_23-2149141634.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar qismi
      appBar: AppBar(
        title: const Text('Smart Shop - Telefon Do\'koni'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      
      // Body qismida GridView
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3 ta ustun
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.7, // Vidjetning bo'yi va eni nisbati
          ),
          itemCount: phones.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Column(
                children: [
                  // Telefon rasmi
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                      child: Image.network(
                        phones[index]['image']!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.phone_android),
                      ),
                    ),
                  ),
                  // Telefon nomi va narxi
                  Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Column(
                      children: [
                        Text(
                          phones[index]['name']!,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          phones[index]['price']!,
                          style: const TextStyle(color: Colors.green, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}