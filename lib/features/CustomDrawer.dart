import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final String activePage;
  final Function(int)? onNavigate;



  const CustomDrawer({
    Key? key,
    required this.activePage,
    this.onNavigate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF2B473B), // اللون الأخضر الغامق
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- الهيدر (الصورة والاسم وزرار الإغلاق) ---
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: Color(0xFF517363),
                    child: Text(
                      'RB',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rebecca',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(
                        'Barbara',
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                      onPressed: () => Navigator.pop(context), // قفل الدرور
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --- عناصر القائمة ---
            _buildDrawerItem(
              icon: Icons.home_outlined,
              title: 'Home',
              isActive: activePage == 'Home',
              onTap: () {
                Navigator.pop(context);
                onNavigate?.call(0); // يروح لشاشة رقم 0 (Home)
              },
            ),
            _buildDrawerItem(
              icon: Icons.person_outline,
              title: 'Profile',
              isActive: activePage == 'Profile',
              onTap: () {},
            ),
            _buildDrawerItem(
              icon: Icons.notifications_none,
              title: 'Notifications',
              isActive: activePage == 'Notifications',
              onTap: () {},
            ),
            _buildDrawerItem(
              icon: Icons.insert_chart_outlined,
              title: 'Stats',
              isActive: activePage == 'Stats',
              onTap: () {
                Navigator.pop(context);
                onNavigate?.call(1); // يروح لشاشة رقم 1 (Analytics)
              },
            ),
            _buildDrawerItem(
              icon: Icons.calendar_today_outlined,
              title: 'Schedule',
              isActive: activePage == 'Schedule',
              onTap: () {},
            ),
            _buildDrawerItem(
              icon: Icons.settings_outlined,
              title: 'Settings',
              isActive: activePage == 'Settings',
              onTap: () {
                Navigator.pop(context);
                onNavigate?.call(2); // يروح لشاشة رقم 2 (Settings)
              },
            ),

            const Spacer(),

            // --- الفوتر (الإيميل) ---
            Divider(color: Colors.white.withOpacity(0.1), indent: 24, endIndent: 24),
            const Padding(
              padding: EdgeInsets.only(left: 24.0, bottom: 30.0, top: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Logged in as',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'rebecca@smarthome.io',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // الدالة الخاصة بتصميم الزرار
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isActive ? Colors.white.withOpacity(0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isActive ? Colors.white : Colors.grey.shade400,
                size: 24,
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.grey.shade400,
                  fontSize: 16,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}