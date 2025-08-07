import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/screens/ApplicartionsScreen/applications_screen.dart';
import 'package:flutter_starter_kit/screens/HireStaffProfileScreen/hire_staff_profile_screen.dart';
import 'package:flutter_starter_kit/screens/HireStaffScreen/hire_staff_screen.dart';
import 'package:flutter_starter_kit/screens/InvitesScreen/invites_screen.dart';
import 'package:flutter_starter_kit/screens/JobCategoriesScreen/job_categories_screen.dart';
import 'package:sizer/sizer.dart';
import '../JobPrefrencesScreen/job_prefrence_screen.dart';

// Import your screen widgets (update paths as necessary)

/// The MainScreen contains the persistent bottom navigation bar and an IndexedStack for screen content.
class HireStaffBottomNavBar extends StatefulWidget {
  const HireStaffBottomNavBar({Key? key}) : super(key: key);

  @override
  State<HireStaffBottomNavBar> createState() => _HireStaffBottomNavBarState();
}

class _HireStaffBottomNavBarState extends State<HireStaffBottomNavBar> {
  // The index of the currently selected tab.
  int _currentIndex = 0;

  // List of pages for each bottom nav tab.
  final List<Widget> _pages = [
    const HireStaffScreen(), // Home tab (your HomePage2 screen)
    const JobCatergoriesScreen(), // Favourites screen
    const ApplicationsScreen(), // Chat screen
    const HireStaffProfileScreen(), // Profile screen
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
      // The body is an IndexedStack to preserve state on each tab.
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      // Persistent custom bottom navigation bar.
      bottomNavigationBar: CustomJobBottomNavigationBar(
        selectedIndex: _currentIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}

class CustomJobBottomNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;

  const CustomJobBottomNavigationBar({
    Key? key,
    required this.selectedIndex,
    required this.onItemTapped,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 6.5.h,
      decoration: BoxDecoration(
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
        color: Colors.white,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25), topRight: Radius.circular(25)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Home Tab
          InkWell(
            onTap: () => onItemTapped(0),
            child: JobBottomNavItem(
              icon: "assets/icons/home_selected.png",
              isSelected: selectedIndex == 0,
              label: '',
              selectedIcon: 'assets/icons/job_home_unselected.png',
            ),
          ),
          // Favourites Tab
          InkWell(
            onTap: () => onItemTapped(1),
            child: JobBottomNavItem(
              icon: "assets/icons/job_catergory_selected.png",
              isSelected: selectedIndex == 1,
              label: '',
              selectedIcon: 'assets/icons/job_category_unselected.png',
            ),
          ),
          // Chat Tab
          InkWell(
            onTap: () => onItemTapped(2),
            child: JobBottomNavItem(
              icon: "assets/icons/job_applise_selected.png",
              isSelected: selectedIndex == 2,
              label: '',
              selectedIcon: 'assets/icons/job_applise_unselected.png',
            ),
          ),
          // Profile Tab
          InkWell(
            onTap: () => onItemTapped(3),
            child: JobBottomNavItem(
              icon: "assets/icons/job_prefrence_selected.png",
              isSelected: selectedIndex == 3,
              label: '',
              selectedIcon: 'assets/icons/job_prefrence_unselected.png',
            ),
          ),
        ],
      ),
    );
  }
}

class JobBottomNavItem extends StatelessWidget {
  final String icon;
  final String selectedIcon;
  final bool isSelected;
  final String label;

  const JobBottomNavItem({
    Key? key,
    required this.icon,
    required this.isSelected,
    required this.label,
    required this.selectedIcon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        isSelected
            ? Image.asset(
                icon,
                height: 25,
                width: 25,
              )
            : Image.asset(
                selectedIcon,
                height: 25,
                width: 25,
              ),
        // Text(
        //   label,
        //   style: TextStyle(
        //     color: isSelected ? Colors.deepPurple : Colors.grey,
        //     fontSize: 12,
        //   ),
        // ),
      ],
    );
  }
}
