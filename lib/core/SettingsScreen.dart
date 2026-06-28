import 'package:flutter/material.dart';
import '../features/AppColors.dart';
import '../features/CustomDrawer.dart';

class SettingsScreen extends StatefulWidget {
  final Function(int)? onNavigate;
  const SettingsScreen({Key? key, this.onNavigate}) : super(key: key);

  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  bool darkModeEnabled = false;
  bool soundEffectsEnabled = true;
  bool locationEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Settings',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),

        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Color(0xFF4A896D),
              child: Text(
                'EK',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      drawer: CustomDrawer(
        activePage: 'setting',
        onNavigate: widget.onNavigate,
      ),

      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        width: double.infinity,
        child: ListView(

          children: [
            // Profile Card
            Container(
              margin: EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Color(0xFF2B473B),
                borderRadius: BorderRadius.circular(20),
              ),

              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: Stack(
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage('assets/images/profile.png'),
                    ),
                    Positioned(bottom: 2, right: 2, child: Container(
                        width: 13,
                        height: 13,
                        decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle,
                          border: Border.all(
                            color: Color(0xFF2B473B), // نفس لون خلفية الكارد عشان تظبط الحواف
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                title: Text(
                  'eslam hany',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Text(
                  'eslamelkomy@smarthome.io',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.white70,
                ),
              ),
            ),

            Text(
              'ACCOUNT',
              style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            Container(
              margin: EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  settingItem(Icons.person_outline, 'Edit Profile', 'Rebecca Barbara'),
                  Divider(height: 1, color: Colors.grey.shade200, indent: 70),
                  settingItem(Icons.visibility_outlined, 'Privacy', 'Manage your data'),
                  Divider(height: 1, color: Colors.grey.shade200, indent: 70),
                  settingItem(Icons.shield_outlined, 'Security', 'Password · 2FA enabled'),
                ],
              ),
            ),

            Text(
              'PREFERENCES',
              style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            Container(
              margin: EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  settingSwitchItem(
                    Icons.notifications_none,
                    'Notifications',
                    'Alerts & reminders',
                    notificationsEnabled,
                    (val) => setState(() => notificationsEnabled = val),
                  ),
                  Divider(height: 1, color: Colors.grey.shade200, indent: 70),
                  settingSwitchItem(
                    Icons.dark_mode_outlined,
                    'Dark Mode',
                    'Switch appearance',
                    darkModeEnabled,
                    (val) => setState(() => darkModeEnabled = val),
                  ),
                  Divider(height: 1, color: Colors.grey.shade200, indent: 70),
                  settingSwitchItem(
                    Icons.volume_up_outlined,
                    'Sound Effects',
                    'Device feedback tones',
                    soundEffectsEnabled,
                    (val) => setState(() => soundEffectsEnabled = val),
                  ),
                  Divider(height: 1, color: Colors.grey.shade200, indent: 70),
                  settingSwitchItem(
                    Icons.language,
                    'Location',
                    'Used for automations',
                    locationEnabled,
                    (val) => setState(() => locationEnabled = val),
                  ),
                ],
              ),
            ),

            Text(
              'SYSTEM',
              style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),

            Container(
              margin: EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  settingItem(Icons.phone_iphone, 'Connected Devices', '12 devices paired'),
                  Divider(height: 1, color: Colors.grey.shade200, indent: 70),
                  settingItem(Icons.wifi, 'Wi-Fi & Network', 'HomeNet_5G'),
                  Divider(height: 1, color: Colors.grey.shade200, indent: 70),
                  settingItem(Icons.help_outline, 'Help & Support', 'FAQs and contact'),
                  Divider(height: 1, color: Colors.grey.shade200, indent: 70),
                  settingItem(Icons.info_outline, 'About', 'Version 2.4.1'),
                ],
              ),
            ),

            Container(
              margin: EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.logout, color: Colors.red),
                ),
                title: Text(
                  'Sign Out',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
                ),
                subtitle: Text('Rebecca Barbara', style: TextStyle(color: Colors.grey, fontSize: 12)),
                trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                onTap: () {},
              ),
            ),
          ],
        ),
      ),

    );
  }

////////////////////////////////////////////////////////////////////////////
//////////////////////////////// widgets methode/////////////////////////////
////////////////////////////////////////////////////////////////////

  Widget settingItem(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.black54),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey, fontSize: 12)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
    );
  }

  Widget settingSwitchItem(IconData icon, String title, String subtitle, bool switchValue, ValueChanged<bool> onChanged) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.black54),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey, fontSize: 12)),
      trailing: Switch(
        value: switchValue,
        onChanged: onChanged,
      ),
    );
  }
}