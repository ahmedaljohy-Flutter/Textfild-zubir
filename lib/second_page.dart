import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String textData;

  const SecondPage({required this.textData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الصفحة الثانية")),
      body: Center(
        child: Text(
          "النص الذي تم استقباله: $textData",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}