import 'package:farm_pulse/screens/chart_screen.dart';
import 'package:farm_pulse/screens/settings_remote.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1, color: Color(0xffeeeeee)),
          BottomNavigationBar(
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            currentIndex: currentIndex,
            selectedItemColor: Color(0xff2196f3),
            unselectedItemColor: Color(0xff9e9e9e),
            type: BottomNavigationBarType.fixed,
            elevation: 1,
            backgroundColor: Color(0xffffffff),

            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart),
                label: 'البيانات',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings_remote),
                label: 'التحكم',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notifications_active),
                label: 'الإشعارات',
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: currentIndex,
          children: const [
            ChartScreen(),
            SettingsRemote(),
            Center(child: Text('الإشعارات')),
          ],
        ),
      ),
    );
  }
}
