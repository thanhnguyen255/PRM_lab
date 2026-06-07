import 'package:flutter/material.dart';

class CoreWidgetsDemo extends StatelessWidget {
  const CoreWidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 1')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Flutter Core Widgets Demo',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Icon(Icons.favorite, size: 60),
            const SizedBox(height: 16),
            Image.network(
              'https://picsum.photos/300/180',
              height: 180,
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Nguyen Van A'),
                subtitle: const Text('Flutter Student'),
                trailing: const Icon(Icons.arrow_forward),
              ),
            )
          ],
        ),
      ),
    );
  }
}