import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/prayer_times_screen.dart';
import 'screens/qibla_screen.dart';
import 'screens/quran_screen.dart';
import 'screens/duas_screen.dart';
import 'screens/tasbeeh_screen.dart';
import 'screens/allah_names_screen.dart';

void main() {
  runApp(PrayerApp());
}

class PrayerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prayer App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: HomeScreen(),
      routes: {
        '/prayerTimes': (context) => PrayerTimesScreen(),
        '/qibla': (context) => QiblaScreen(),
        '/quran': (context) => QuranScreen(),
        '/duas': (context) => DuasScreen(),
        '/tasbeeh': (context) => TasbeehScreen(),
        '/allahNames': (context) => AllahNamesScreen(),

      },
    );
  }
}
