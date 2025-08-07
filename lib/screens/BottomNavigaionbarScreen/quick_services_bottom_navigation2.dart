import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/screens/FavouritesScreen/favourite.dart';
import 'package:flutter_starter_kit/screens/ProfileScreen/profile_screen.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:sizer/sizer.dart';
import '../ApplyHistoryScreen/apply_history_screen.dart';
import '../ChatScreen/chats.dart';
import '../QuickServicesHomeScreen/quick_services_homescreen.dart';

// Import your screen widgets (update paths as necessary)

/// The MainScreen contains the persistent bottom navigation bar and an IndexedStack for screen content.
class QuickServicesBottomNavBar extends StatefulWidget {
  const QuickServicesBottomNavBar({Key? key}) : super(key: key);

  @override
  State<QuickServicesBottomNavBar> createState() =>
      _QuickServicesBottomNavBarState();
}

class _QuickServicesBottomNavBarState extends State<QuickServicesBottomNavBar> {
  // The index of the currently selected tab.
  int _currentIndex = 0;

  // List of pages for each bottom nav tab.
  final List<Widget> _pages = const [
    QuickServicesHomeScreen(), // Home tab (your HomePage2 screen)
    Favourites(), // Favourites screen
    ChatListScreen(), // Chat screen
    ApplyHistoryScreen(), // Profile screen
  ];

  // Switch screen by updating the current index.
  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      // The body is an IndexedStack to preserve state on each tab.
      // body: IndexedStack(
      //   index: _currentIndex,
      //   children: _pages,
      // ),
      body: _pages[_currentIndex],
      // Persistent custom bottom navigation bar.
      bottomNavigationBar: CustomBottomNavigationBar(
        selectedIndex: _currentIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}

class CustomBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  const CustomBottomNavigationBar({
    Key? key,
    required this.selectedIndex,
    required this.onItemTapped,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 4.w, right: 4.w, bottom: 1.h),
      child: Container(
        height: 6.5.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
          border:
              const GradientBoxBorder(gradient: ThemeConstants.kAppGradient),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFADA0FF).withOpacity(0.1),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: const Color(0xFF4B3ABC).withOpacity(0.1),
              spreadRadius: 0,
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Home Tab
            InkWell(
              onTap: () => onItemTapped(0),
              child: BottomNavItem(
                icon: "assets/icons/home_selected.png",
                isSelected: selectedIndex == 0,
                label: 'Home',
                selectedIcon: 'assets/icons/home_unselected.png',
              ),
            ),
            // Favourites Tab
            InkWell(
              onTap: () => onItemTapped(1),
              child: BottomNavItem(
                icon: "assets/icons/favourites_selected.png",
                isSelected: selectedIndex == 1,
                label: 'Favourites',
                selectedIcon: 'assets/icons/favourites_unselected.png',
              ),
            ),
            // Chat Tab
            InkWell(
              onTap: () => onItemTapped(2),
              child: BottomNavItem(
                icon: "assets/icons/chat_selected.png",
                isSelected: selectedIndex == 2,
                label: 'Chat',
                selectedIcon: 'assets/icons/chat_unselected.png',
              ),
            ),
            // Profile Tab
            InkWell(
              onTap: () => onItemTapped(3),
              child: BottomNavItem(
                icon: "assets/icons/histort_selected.png",
                isSelected: selectedIndex == 3,
                label: 'Profile',
                selectedIcon: 'assets/icons/history_unselected.png',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomNavItem extends StatelessWidget {
  final String icon;
  final String selectedIcon;
  final bool isSelected;
  final String label;

  const BottomNavItem({
    Key? key,
    required this.icon,
    required this.isSelected,
    required this.label,
    required this.selectedIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 15.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isSelected
              ? Image.asset(
                  icon,
                  height: 2.8.h,
                  width: 2.8.h,
                )
              : Image.asset(
                  selectedIcon,
                  height: 2.8.h,
                  width: 2.8.h,
                ),
        ],
      ),
    );
  }
}
