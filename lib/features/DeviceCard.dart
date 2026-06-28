import 'package:flutter/material.dart';

class DeviceCard extends StatelessWidget {
  final String deviceName;
  final String statusText;
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const DeviceCard({
    Key? key,
    required this.deviceName,
    required this.statusText,
    required this.icon,
    required this.isActive,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bgColor = isActive ? const Color(0xFF2B473B) : Colors.white;
    final textColor = isActive ? Colors.white : Colors.black;
    final iconBgColor = isActive ? Colors.white.withOpacity(0.15) : Colors.grey.shade100;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isActive ? [] : [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: textColor, size: 24),
          ),
          const Spacer(),
          Text(
            deviceName,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                statusText,
                style: TextStyle(
                  color: textColor.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),

              // --- الزرار المتحرك (Toggle Switch) ---
              GestureDetector(
                onTap: onTap,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250), // سرعة الحركة
                  width: 44,
                  height: 24,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    // لو شغال شفاف (عشان ياخد لون الكارت)، لو مطفي رمادي فاتح
                    color: isActive ? Colors.transparent : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  // بيخلي الدايرة يمين لو شغال، وشمال لو مطفي
                  alignment: isActive ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              )
              // --------------------------------------

            ],
          ),
        ],
      ),
    );
  }
}