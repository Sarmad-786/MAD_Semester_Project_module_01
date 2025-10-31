import 'package:flutter/material.dart';
import 'prayer_times_screen.dart';
import 'qibla_screen.dart';
import 'allah_names_screen.dart';
import 'duas_screen.dart';
import 'quran_screen.dart';
import 'tasbeeh_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _opacityAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: _opacityAnimation,
                  child: Image.asset('assets/images/mosque.png', height: 120),
                ),
                const SizedBox(height: 20),
                Text(
                  'Welcome to My Prayer App',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),

                // Prayer Times
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/prayerTimes'),
                  icon: Icon(Icons.access_time),
                  label: Text('View Prayer Times'),
                ),
                const SizedBox(height: 15),

                // Qibla
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/qibla'),
                  icon: Icon(Icons.explore),
                  label: Text('Qibla Direction'),
                ),
                const SizedBox(height: 15),

                // 99 Names of Allah
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/allahNames'),
                  icon: Icon(Icons.star),
                  label: Text('99 Names of Allah'),
                ),
                const SizedBox(height: 15),


                // Daily Duas
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/duas'),
                  icon: Icon(Icons.menu_book),
                  label: Text('Daily Duas'),
                ),
                const SizedBox(height: 15),

                // Quranic Ayat
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/quran'),
                  icon: Icon(Icons.book),
                  label: Text('Quranic Ayat'),
                ),
                const SizedBox(height: 15),

                // Tasbeeh Tracker
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/tasbeeh'),
                  icon: Icon(Icons.add_circle_outline),
                  label: Text('Tasbeeh Tracker'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
