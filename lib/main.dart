import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GanjilGenapPage(),
    );
  }
}

class GanjilGenapPage extends StatefulWidget {
  @override
  _GanjilGenapPageState createState() => _GanjilGenapPageState();
}

class _GanjilGenapPageState extends State<GanjilGenapPage> {
  TextEditingController controller = TextEditingController();
  String hasil = "";
  String? pilihan; // dropdown

  void cekAngka() {
    int? angka = int.tryParse(controller.text);

    if (controller.text.isEmpty) {
      hasil = "Input tidak boleh kosong";
    } else if (angka == null) {
      hasil = "Input harus angka";
    } else if (pilihan == null) {
      hasil = "Pilih dulu ganjil atau genap";
    } else {
      if (pilihan == "Ganjil") {
        if (angka % 2 != 0) {
          hasil = "Benar, ini Ganjil";
        } else {
          hasil = "Salah, ini Genap";
        }
      } else if (pilihan == "Genap") {
        if (angka % 2 == 0) {
          hasil = "Benar, ini Genap";
        } else {
          hasil = "Salah, ini Ganjil";
        }
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dropdown Ganjil Genap"),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nama: nafisahani"),
            Text("NPM: 247006516037"),

            SizedBox(height: 20),

            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan angka",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            DropdownButton<String>(
              hint: Text("Pilih Ganjil / Genap"),
              value: pilihan,
              isExpanded: true,
              items: ["Ganjil", "Genap"].map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  pilihan = value;
                });
              },
            ),

            SizedBox(height: 15),

            ElevatedButton(
              onPressed: cekAngka,
              child: Text("Cek"),
            ),

            SizedBox(height: 20),

            Text(
              hasil,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}