import 'package:flutter/material.dart';
import 'package:edutech/Student/View/StudentDashboard.dart';
import 'package:edutech/Student/View/LMSView.dart';
import 'package:edutech/Student/View/StudentProfile.dart';
import 'package:edutech/Student/View/Setting.dart';

class StudentMainLayout extends StatefulWidget {
  final int currentIndex;

  const StudentMainLayout({super.key, required this.currentIndex});

  @override
  State<StudentMainLayout> createState() => _StudentMainLayoutState();
}

class _StudentMainLayoutState extends State<StudentMainLayout> {
  late int _selectedIndex;

  final List<Widget> _pages = const [
    StudentDashboard(),
    Lmsview(),
    Studentprofile(),
    Setting(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.currentIndex;
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => StudentMainLayout(currentIndex: index)),
    );
  }

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomAppBar(
        
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navItem(Icons.home, "Home", 0),
              _navItem(Icons.school_outlined, "LMS", 1),
              _navItem(Icons.person_2_sharp, "Profile", 2),
              _navItem(Icons.settings, "Setting", 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final bool active = _selectedIndex == index;
       final cs = Theme.of(context).colorScheme.onTertiary;
    return InkWell(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? Colors.green : cs),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: active ? Colors.green : cs,
            ),
          ),
        ],
      ),
    );
  }
}
