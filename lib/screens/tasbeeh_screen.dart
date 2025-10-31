import 'package:flutter/material.dart';

class TasbeehScreen extends StatefulWidget {
  @override
  _TasbeehScreenState createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tasbeeh Tracker')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Count: $count', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => setState(() => count++),
              child: Text('Add Tasbeeh'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => setState(() => count = 0),
              child: Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
