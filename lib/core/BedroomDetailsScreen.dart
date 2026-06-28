import 'package:flutter/material.dart';
import '../features/AppColors.dart';
import '../features/CustomDrawer.dart';
import '../features/DeviceCard.dart';
import 'BedroomDetailsScreen.dart';

class BedroomDetailsScreen extends StatefulWidget {
  final Function(int)? onNavigate;
  const BedroomDetailsScreen({super.key, this.onNavigate});

  @override
  State<BedroomDetailsScreen> createState() => _BedroomDetailsScreenState();
}

class _BedroomDetailsScreenState extends State<BedroomDetailsScreen> {
  List<bool> devicesState = [true, false, false, false];

  // قائمة المشاهد (Scenes)
  final List<Map<String, dynamic>> scenes = [
    {'icon': Icons.nightlight_round, 'label': 'Sleep'},
    {'icon': Icons.wb_sunny, 'label': 'Morning'},
    {'icon': Icons.power_settings_new, 'label': 'Focus'},
    {'icon': Icons.wifi, 'label': 'Away'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
        body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 350,
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage("assets/images/BadroomPicture.webp"),
                  fit: BoxFit.cover,
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('Bedroom', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('4 devices · 20°C', style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. إحصائيات الغرفة (Temp, Humidity, Air Quality)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.05),
                          spreadRadius: 1,
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _StatItem(icon: Icons.thermostat, value: '20°C', label: 'Temperature'),
                        _StatItem(icon: Icons.water_drop, value: '55%', label: 'Humidity'),
                        _StatItem(icon: Icons.air, value: 'Good', label: 'Air Quality'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text('Devices', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    itemBuilder: (context, index) {
                      List<String> names = ['Ceiling Light', 'Ceiling Fan', 'AC Unit', 'Bedside Lamp'];
                      List<IconData> icons = [Icons.lightbulb_outline, Icons.air, Icons.ac_unit, Icons.wb_sunny_outlined];
                      return DeviceCard(
                        deviceName: names[index],
                        statusText: devicesState[index] ? 'On' : 'Off',
                        icon: icons[index],
                        isActive: devicesState[index],
                        onTap: () {
                          setState(() {
                            devicesState[index] = !devicesState[index];
                          });
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  // 4. قسم الـ Scenes (باستخدام List)
                  const Text('Scenes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 70,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: scenes.length,
                      separatorBuilder: (context, index) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        return Container(
                          width: 80,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(scenes[index]['icon'], color: const Color(0xFF2B473B)),
                              Text(scenes[index]['label'], style: const TextStyle(fontSize: 12)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ويدجت صغيرة لإحصائيات الغرفة
class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatItem({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF2B473B)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}