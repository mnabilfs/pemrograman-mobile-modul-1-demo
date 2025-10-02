import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final DateTime currentTime;

  const DetailPage({super.key, required this.currentTime});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Waktu")),
      body: Center(
        child: Text(
          "Waktu dikirim: ${currentTime.hour}:${currentTime.minute}:${currentTime.second}",
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
