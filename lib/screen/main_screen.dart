import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:catpedia_app/screen/home_screen.dart';
import 'package:catpedia_app/screen/my_cats_screen.dart';
import 'package:catpedia_app/screen/profile_screen.dart';
import 'package:catpedia_app/utils/constants.dart';

class MainScreen extends StatelessWidget {
  final int initialIndex;

  const MainScreen({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    return _MainScreenBody(initialIndex: initialIndex);
  }
}

class _MainScreenBody extends StatefulWidget {
  final int initialIndex;

  const _MainScreenBody({required this.initialIndex});

  @override
  State<_MainScreenBody> createState() => _MainScreenBodyState();
}

class _MainScreenBodyState extends State<_MainScreenBody> {
  late int _currentIndex;

  final List<Widget> _screens = const [
    HomeScreen(),
    MyCatsScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: secondaryColor,
        unselectedItemColor: subTextColor,
        backgroundColor: Colors.white,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.pets), label: "My Cats"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
