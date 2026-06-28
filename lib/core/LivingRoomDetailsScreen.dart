import 'package:flutter/material.dart';
class LivingRoomDetailsScreen extends StatefulWidget {
  const LivingRoomDetailsScreen({super.key});

  @override
  State<LivingRoomDetailsScreen> createState() => _LivingRoomDetailsScreenState();
}

class _LivingRoomDetailsScreenState extends State<LivingRoomDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Living Room Details'),
      ),
      body: const Center(
        child: Text('Living Room Controls'),
      ),
    );
      }
}
