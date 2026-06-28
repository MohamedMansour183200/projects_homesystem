  import 'package:flutter/material.dart';
  import '../features/AppColors.dart';
  import '../features/CustomDrawer.dart';
import '../features/DeviceCard.dart';
import 'BedroomDetailsScreen.dart';
import 'LivingRoomDetailsScreen.dart';

  class HomeScreen extends StatefulWidget {
    final Function(int)? onNavigate;
    const HomeScreen({super.key, this.onNavigate});

    @override
    State<HomeScreen> createState() => _HomeScreenState();
  }

  class _HomeScreenState extends State<HomeScreen> {
    List<bool> devicesState = [true, false, false, false];
    final List<Map<String, dynamic>> weatherStats = [
      {
        'icon': Icons.thermostat,
        'color': AppColors.backgroundColor,
        'value': '22°C',
        'label': 'Inside',
      },
      {
        'icon': Icons.wb_sunny_outlined,
        'color': Colors.orange,
        'value': '18°C',
        'label': 'Outside',
      },
      {
        'icon': Icons.water_drop_outlined,
        'color': Colors.blue,
        'value': '58%',
        'label': 'Humidity',
      },
    ];

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: AppColors.backgroundColor,

        appBar: AppBar(
          title: Text('My Home'),
          backgroundColor: AppColors.backgroundColor,
          centerTitle: true,
          actions: [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(Icons.person, color: Colors.green),
            ),
          ],
        ),

        drawer: CustomDrawer(
          activePage: 'Home',
          onNavigate: widget.onNavigate,
        ),


        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Wednesday, June 20',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 4),

              Text(
                'Good evening, Rebecca',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6),

              Text('You have 3 rooms active and 12 devices running right now.'),
              SizedBox(height: 20),

              SizedBox(
                height: 110,
                width: double.infinity,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: weatherStats.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final stat = weatherStats[index];
                    return _buildStatCard(
                      icon: stat['icon'],
                      iconColor: stat['color'],
                      value: stat['value'],
                      label: stat['label'],
                    );
                  },
                ),
              ),


              SizedBox(height: 24),
              Expanded(
                child: ListView(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Rooms',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {},
                            child: Text(
                              'See all',
                              style: TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => LivingRoomDetailsScreen(),));
                          },
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/Living_Room.png',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            'Living Room',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '4 devices · 22°C',
                            style: TextStyle(color: Colors.grey),
                          ),
                          trailing: Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ),

                      Container(
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListTile(
                          onTap: () {
                           Navigator.push(context, MaterialPageRoute(builder: (context) => const BedroomDetailsScreen()));
                          },
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(12),

                            child: Image.asset(
                              'assets/images/Bedroom.png',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            'Bedroom',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '3 devices · 20°C',
                            style: TextStyle(color: Colors.grey),
                          ),
                          trailing: Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),

                        ),
                        child: ListTile(
                          onTap: () {
                            // Navigator.push(context, MaterialPageRoute(builder: (context) => KitchenDetailsScreen()));
                          },
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/Kitchen.png',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          title: Text(
                            'Kitchen  ',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '3 devices · 20°C',
                            style: TextStyle(color: Colors.grey),
                          ),
                          trailing: Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      const Text(
                        'Devices',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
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
                          List<String> names = ['Main Light', 'Thermostat', 'AC Unit', 'Front Door'];
                          List<IconData> icons = [Icons.lightbulb_outline, Icons.thermostat, Icons.air, Icons.lock_outline];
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
                      )

                    ]
                )
              ),


              ],),),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Color(0xFF2B473B),
          child: Icon(Icons.add, color: Colors.white),
        ),



      );
    }
  }

  /////////////////////////////////////////////////////////////////////////////////
  ///////////////////////////////////////////////////////////////////////////////
  //////////////////////////////////////////////////////////////////////////////

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Container(
      width: 115, // عرض الكارت
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        // إضافة ظل خفيف جداً عشان يبرز المربع زي الصورة
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
