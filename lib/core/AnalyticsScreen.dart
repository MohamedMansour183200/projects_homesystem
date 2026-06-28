import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // المكتبة المستخدمة لرسم الشارت
import '../features/AppColors.dart';
import '../features/CustomDrawer.dart';
class AnalyticsScreen extends StatelessWidget {

  final Function(int)? onNavigate;
  const AnalyticsScreen({super.key, this.onNavigate});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Analytics',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: const Color(0xFF4A896D),
              child: const Text(
                'RB',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),

      drawer: CustomDrawer(
        activePage: 'Stats',
        onNavigate: onNavigate,

      ),

      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        width: double.infinity,
        child: ListView(
          children: [
            const Text(
              'This week',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 4),
            const Text(
              'Energy Usage',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
            ),
            const SizedBox(height: 16),

            // الكارد الأخضر الكبير اللي بيحتوي على الchart والإجمالي
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2B473B),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total this month',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '48.2 kWh',
                    style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  // نسبة المقارنة بالـ Container الأخضر الفاتح
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.arrow_downward, color: Colors.white, size: 14),
                        SizedBox(width: 4),
                        Text(
                          '12% vs last month',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // هنا تم استخدام الـ Bar Chart من مكتبة fl_chart
                  SizedBox(
                    height: 80,
                    child: BarChart(
                      BarChartData(
                        barGroups: _getBarGroups(),
                        borderData: FlBorderData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        gridData: const FlGridData(show: false),
                        alignment: BarChartAlignment.spaceAround,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Daily Usage',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            //////////////////////////////////////
            _buildEnergyBarItem(
              day: 'Mon',
              percentage: 0.52,
              value: '5.2',
            ),
            _buildEnergyBarItem(
              day: 'Tue',
              percentage: 0.52,
              value: '5.2',
            ),
            _buildEnergyBarItem(
              day: 'Wed',
              percentage: 0.68,
              value: '6.8',
            ),
            _buildEnergyBarItem(
              day: 'Thu',
              percentage: 0.45,
              value: '4.5',
            ),
            _buildEnergyBarItem(day: 'Fri', percentage: 0.63, value: '6.3'),
            _buildEnergyBarItem(day: 'Sat', percentage: 0.85, value: '8.5'),
            _buildEnergyBarItem(day: 'Sun', percentage: 0.55, value: '5.5'),

            const SizedBox(height: 24),

          ////////////////////////////////////////
            const Text(
              'Top Consumers',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            consumerItem(Icons.air, 'AC Unit', 'Bedroom', '12.4 kWh', 0.8),
            consumerItem(Icons.power_settings_new, 'Refrigerator', 'Kitchen', '9.8 kWh', 0.65),
            consumerItem(Icons.lightbulb_outline, 'Lighting', 'All rooms', '7.2 kWh', 0.5),
            consumerItem(Icons.thermostat, 'Thermostat', 'Living Room', '5.1 kWh', 0.35),
          ],
        ),
      ),


    );
  }

  ////////////////////////////////////////////////////////////////////////////
  //////////////////////////////// widgets methods ////////////////////////////
  ////////////////////////////////////////////////////////////////////////////

  // ميثود بناء كروت الأجهزة المستهلكة للطاقة
  Widget consumerItem(IconData icon, String title, String subtitle, String kwh, double progressValue) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.black54),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(kwh, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF2B473B))),
              ],
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 12),

            // هنا استخدام الـ Stack لعمل شريط الـ Progress المُخصص للحواف
            Stack(
              children: [
                Container(
                  height: 6,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: progressValue, // القيمة المستهلكة (من 0.0 إلى 1.0)
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4A896D),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ميثود مساعدة لتوليد البيانات الخاصة بالـ Bar Chart
  List<BarChartGroupData> _getBarGroups() {
    List<double> barValues = [5.2, 6.8, 7.1, 4.9, 6.3, 8.1, 5.5, 6.0, 4.5, 7.0, 8.5];
    return List.generate(barValues.length, (index) {
      // العمود الأخير يظهر بلون أبيض مميز كما في التصميم
      bool isLast = index == barValues.length - 1;
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: barValues[index],
            color: isLast ? Colors.white : Colors.white.withOpacity(0.3),
            width: 14,
            borderRadius: BorderRadius.circular(4),
          )
        ],
      );
    });
  }
}
Widget _buildEnergyBarItem({
  required String day,
  required double percentage,
  required String value,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // 1. اسم اليوم
        SizedBox(
          width: 40,
          child: Text(
            day,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 12),

        // 1. شريط التقدم
        Expanded(
          child: Container(
            height: 8,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.centerLeft,

            child: FractionallySizedBox(
              widthFactor: percentage.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF517363),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),

        // 3. الرقم وكلمة kWh
        SizedBox(
          width: 45,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.black87,
                ),
              ),
              const Text(
                'kWh',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}