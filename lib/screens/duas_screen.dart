import 'package:flutter/material.dart';

class DuasScreen extends StatelessWidget {
  final List<String> duas = [
    'Before Eating: "Bismillah"',
    'After Eating: "Alhamdulillah"',
    'Before Sleeping: "Allahumma bismika amutu wa ahya"',
    'When Waking Up: "Alhamdulillahilladhi ahyana"',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daily Duas')),
      body: ListView.builder(
        itemCount: duas.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              title: Text(duas[index], style: TextStyle(fontSize: 18)),
            ),
          );
        },
      ),
    );
  }
}
