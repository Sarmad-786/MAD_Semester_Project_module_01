import 'package:flutter/material.dart';
import '../models/prayer_model.dart';

class PrayerTimesScreen extends StatefulWidget {
  @override
  State<PrayerTimesScreen> createState() => _PrayerTimesScreenState();
}

class _PrayerTimesScreenState extends State<PrayerTimesScreen> {
  final List<PrayerTime> prayerTimes = [
    PrayerTime(name: 'Fajr', time: '5:10 AM', image: 'assets/images/mosque.png'),
    PrayerTime(name: 'Dhuhr', time: '12:30 PM', image: 'assets/images/mosque.png'),
    PrayerTime(name: 'Asr', time: '4:15 PM', image: 'assets/images/mosque.png'),
    PrayerTime(name: 'Maghrib', time: '6:10 PM', image: 'assets/images/mosque.png'),
    PrayerTime(name: 'Isha', time: '7:30 PM', image: 'assets/images/mosque.png'),
  ];

  bool _showList = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Prayer Times')),
      body: Center(
        child: AnimatedCrossFade(
          duration: Duration(seconds: 1),
          firstChild: ListView.builder(
            itemCount: prayerTimes.length,
            itemBuilder: (context, index) {
              final prayer = prayerTimes[index];
              return Card(
                margin: EdgeInsets.all(8),
                elevation: 4,
                child: ListTile(
                  leading: Image.asset(prayer.image, height: 40),
                  title: Text(prayer.name, style: TextStyle(fontSize: 18)),
                  trailing: Text(
                    prayer.time,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          ),
          secondChild: Center(
            child: Text(
              'Prayer Times Hidden',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          crossFadeState:
          _showList ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _showList = !_showList),
        child: Icon(Icons.swap_horiz),
        tooltip: 'Toggle View',
      ),
    );
  }
}
