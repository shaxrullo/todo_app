import 'package:flutter/material.dart';

class Non {
  final String nomi;
  final String narxi;

  Non({required this.nomi, required this.narxi});
}

class NonKatalogi extends StatefulWidget {
  const NonKatalogi({super.key});

  @override
  State<NonKatalogi> createState() => _NonKatalogiState();
}

class _NonKatalogiState extends State<NonKatalogi> {
  final TextEditingController nomiController = TextEditingController();
  final TextEditingController narxiController = TextEditingController();

  List<Non> nonlar = [
    Non(nomi: "Non", narxi: "4 000"),
    Non(nomi: "Gijda non", narxi: "6 000"),
    Non(nomi: "Patir non", narxi: "10 000"),
    Non(nomi: "Novvoy non", narxi: "5 000"),
    Non(nomi: "Yopgan non", narxi: "3 500"),
    Non(nomi: "Shirmoy non", narxi: "12 000"),
  ];

  void _yangiNonQoshish() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Non qo'shish"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomiController,
                decoration: const InputDecoration(hintText: "Non yozing"),
              ),
              TextField(
                controller: narxiController,
                decoration: const InputDecoration(hintText: "Narxi kiriting"),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Bekor qilish"),
            ),
            ElevatedButton(
              onPressed: () {
                if (nomiController.text.isNotEmpty &&
                    narxiController.text.isNotEmpty) {
                  setState(() {
                    nonlar.add(
                      Non(
                        nomi: nomiController.text,
                        narxi: narxiController.text,
                      ),
                    );
                  });
                  nomiController.clear();
                  narxiController.clear();
                  Navigator.pop(context);
                }
              },
              child: const Text("Qo'shish"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _yangiNonQoshish();
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: const Text("Non do'koni"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18.0),
            child: Icon(Icons.production_quantity_limits_sharp),
          ),
        ],
        centerTitle: true,
        backgroundColor: Colors.orangeAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.8,
          ),
          itemCount: nonlar.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                      child: Image.network(
                        "https://dostavo4ka.uz/upload-file/2021/07/05/6239/750x750-9b2d792c-266d-41c6-af4c-e50ddcd703ed.jpg",
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      children: [
                        Text(
                          nonlar[index].nomi,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "${nonlar[index].narxi} so'm",
                          style: const TextStyle(
                            color: Colors.green,
                            fontSize: 14,
                          ),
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

class mypro extends StatelessWidget {
  const mypro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: 200,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.green.shade200,
              boxShadow: [BoxShadow(color: Colors.orange, blurRadius: 12)],
            ),
          ),
        ],
      ),
    );
  }
}
