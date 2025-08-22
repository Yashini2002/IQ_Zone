import 'package:flutter/material.dart';
import 'package:iqzone_app/Views/leaderboard.dart';
import 'package:iqzone_app/Views/profile_screen.dart';
import 'package:iqzone_app/Views/quiz_category.dart';

class NavBarCategorySelectionScreen extends StatefulWidget {
  final int initialIndex;
  const NavBarCategorySelectionScreen({super.key, this.initialIndex = 1});

  @override
  State<NavBarCategorySelectionScreen> createState() => _NavBarCategorySelectionScreenState();
}

class _NavBarCategorySelectionScreenState 
  extends State<NavBarCategorySelectionScreen> {
    final PageStorageBucket bucket = PageStorageBucket();
    final pages = [
      const QuizCategory(),
      const Leaderboard(),
      const ProfileScreen(),
    ];
    late int selectedIndex;
    @override
    void initState() {
      selectedIndex = widget.initialIndex;
      super.initState();
       
    }
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageStorage(
        bucket: bucket, 
        child: pages[selectedIndex]
      ),
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        currentIndex: selectedIndex,
          onTap: (index){
            setState(() {
              selectedIndex = index;
            });
          },
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        items: const[
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.leaderboard),
            label: 'Leaderboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ]),
    );
  }
}
