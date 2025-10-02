import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'refresh_time_stateless.dart';
import 'refresh_time_stateful.dart';
import 'time_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TimeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Refresh Waktu Sekarang',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stateful vs Stateless")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const RefreshTimeStateless()),
                );
              },
              child: const Text("StatelessWidget"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const RefreshTimeStateful()),
                );
              },
              child: const Text("StatefulWidget"),
            ),
          ],
        ),
      ),
    );
  }
}
