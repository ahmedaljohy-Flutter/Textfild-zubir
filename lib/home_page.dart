import 'package:flutter/material.dart';
import 'second_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController field1Controller = TextEditingController();
  TextEditingController field2Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الصفحة الرئيسية")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: field1Controller,
              decoration: const InputDecoration(
                labelText: "أدخل النص هنا",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: field2Controller,
              decoration: const InputDecoration(
                labelText: "النص المنسوخ يظهر هنا",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  field2Controller.text = field1Controller.text;
                });
              },
              child: const Text("نسخ النص إلى الحقل الثاني"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SecondPage(
                      textData: field1Controller.text,
                    ),
                  ),
                );
              },
              child: const Text("الانتقال للصفحة الثانية"),
            ),
          ],
        ),
      ),
    );
  }
}