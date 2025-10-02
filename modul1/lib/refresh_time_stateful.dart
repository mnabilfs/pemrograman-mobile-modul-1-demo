import 'package:flutter/material.dart';
import 'detail_page.dart';
import 'package:provider/provider.dart';
import 'time_provider.dart';

class RefreshTimeStateful extends StatefulWidget {
  const RefreshTimeStateful({super.key});

  @override
  State<RefreshTimeStateful> createState() => _RefreshTimeStatefulState();
}

class _RefreshTimeStatefulState extends State<RefreshTimeStateful> {
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
  }

  void _refreshTime() {
    setState(() {
      _now = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("Build dipanggil pada ${DateTime.now()}");

    return Scaffold(
      appBar: AppBar(title: const Text("Refresh Waktu (Stateful)")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Waktu sekarang:", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text(
              "${_now.hour}:${_now.minute}:${_now.second}",
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _refreshTime,
              child: const Text("Refresh (Stateful)"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(currentTime: _now),
                  ),
                );
              },
              child: const Text("Lihat Detail"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () =>
                  context.read<TimeProvider>().refreshTime(), // Provider
              child: const Text("Refresh (Provider)"),
            ),
            const SizedBox(height: 10),
            Text(
              "Provider: ${context.watch<TimeProvider>().now.hour}:"
              "${context.watch<TimeProvider>().now.minute}:"
              "${context.watch<TimeProvider>().now.second}",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
