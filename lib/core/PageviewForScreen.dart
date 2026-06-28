import 'package:flutter/material.dart';

import 'HomeScreen.dart';
import 'AnalyticsScreen.dart';
import 'SettingsScreen.dart';

class PageviewForScreen extends StatefulWidget {
  const PageviewForScreen({super.key});

  @override
  State<PageviewForScreen> createState() => _PageviewForScreenState();
}

class _PageviewForScreenState extends State<PageviewForScreen> {
  int _currentIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // 1. أضفنا هذه الدالة للتحكم في تغيير الصفحة من أي مكان
  void _goToPage(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      HomeScreen(onNavigate: _goToPage),
      AnalyticsScreen(onNavigate: _goToPage),
      SettingsScreen(onNavigate: _goToPage),
    ];

    return Scaffold(
      body: PageView(
        controller: _pageController,
        // ضفنا السطر ده عشان نمنع سحب الشاشة بالايد، عشان ميتعارضش مع سحب الـ Drawer
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: _screens, // استخدمنا القائمة بعد التعديل
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF2B473B),
        unselectedItemColor: Colors.grey,
        onTap: _goToPage, // استخدمنا نفس الدالة هنا عشان الكود يكون أنظف
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.analytics_outlined),
            activeIcon: Icon(Icons.analytics),
            label: 'Analytics',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}