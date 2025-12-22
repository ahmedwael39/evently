// import 'package:evently/app_theme.dart';
import 'package:evently/add_event.dart';
import 'package:evently/app_theme.dart';
import 'package:evently/nav_icons.dart';
import 'package:evently/tabs/home/home.dart';
import 'package:evently/tabs/love/love.dart';
import 'package:evently/tabs/profile/profile.dart';
import 'package:evently/tabs/map/map.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentindex = 0;

  List<Widget> tabs = [Home(), Map(), Love(), Profile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentindex],
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        shape: CircularNotchedRectangle(),
        color: AppTheme.lightmodeprimary,
        clipBehavior: Clip.antiAlias,
        notchMargin: 6,
        child: BottomNavigationBar(
          elevation: 0.0,
          currentIndex: currentindex,
          onTap: (index) {
            if (currentindex == index) return;
            currentindex = index;
            setState(() {});
          },
          items: [
            BottomNavigationBarItem(
              icon: NavIcons(image: 'Home.svg'),
              activeIcon: NavIcons(image: 'Home_active.svg'),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: NavIcons(image: 'Map.svg'),
              activeIcon: NavIcons(image: 'map_active.svg'),
              label: 'Map',
            ),
            BottomNavigationBarItem(
              icon: NavIcons(image: 'Heart.svg'),
              activeIcon: NavIcons(image: 'Heart_active.svg'),
              label: 'Love',
            ),
            BottomNavigationBarItem(
              icon: NavIcons(image: 'User.svg'),
              activeIcon: NavIcons(image: 'User_active.svg'),
              label: 'Profile',
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => AddEvent(),));
        },
        child: Icon(Icons.add, size: 36),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
