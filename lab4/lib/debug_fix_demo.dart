import 'package:flutter/material.dart';

class DebugFixDemo extends StatefulWidget {
  const DebugFixDemo({super.key});

  @override
  State<DebugFixDemo> createState() => _DebugFixDemoState();
}

class _DebugFixDemoState extends State<DebugFixDemo> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Exercise 5')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text(
                'Common UI Fixes',
                style: TextStyle(fontSize: 22),
              ),
              const SizedBox(height: 16),

              // Fix 1: ListView inside Column using SizedBox/Expanded
              SizedBox(
                height: 150,
                child: ListView.builder(
                  itemCount: 5,
                  itemBuilder: (_, index) =>
                      ListTile(title: Text('Item ${index + 1}')),
                ),
              ),

              const SizedBox(height: 16),

              Text('Counter: $counter'),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    counter++;
                  });
                },
                child: const Text('Increase'),
              ),

              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                  );
                },
                child: const Text('Open DatePicker'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}