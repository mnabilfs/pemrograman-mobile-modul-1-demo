import 'package:flutter/material.dart';

class RefreshTimeStateless extends StatelessWidget {
  const RefreshTimeStateless({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now(); // hanya sekali saat build

    return Scaffold(
      appBar: AppBar(title: const Text("Refresh Waktu (Stateless)")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Waktu sekarang:", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text(
              "${now.hour}:${now.minute}:${now.second}",
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Stateless tidak bisa refresh!")),
                );
              },
              child: const Text("Refresh"),
            ),
          ],
        ),
      ),
    );
  }
}
