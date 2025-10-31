import 'package:flutter/material.dart';

class QuranScreen extends StatelessWidget {
  final List<String> ayats = [
    '"Indeed, prayer prohibits immorality and wrongdoing." (Quran 29:45)',
    '"So remember Me; I will remember you." (Quran 2:152)',
    '"Verily, in the remembrance of Allah do hearts find rest." (Quran 13:28)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quranic Ayat')),
      body: ListView.builder(
        itemCount: ayats.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                ayats[index],
                style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
      ),
    );
  }
}
