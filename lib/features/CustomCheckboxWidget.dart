import 'package:flutter/material.dart';

class CustomCheckboxWidget extends StatefulWidget {
  final String text; // المتغير اللي هيستقبل النص من بره

  const CustomCheckboxWidget({
    super.key,
    required this.text, // خليناه required عشان لازم تمرر نص وإنت بتستدعيه
  });

  @override
  State<CustomCheckboxWidget> createState() => _CustomCheckboxWidgetState();
}

class _CustomCheckboxWidgetState extends State<CustomCheckboxWidget> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: isChecked,
          activeColor: const Color(0xFF2B473B), // اللون الأخضر
          onChanged: (bool? newValue) {
            setState(() {
              isChecked = newValue ?? false;
            });
          },
        ),
        Expanded(
          child: Text(
            widget.text, // هنا استخدمنا النص الممرر للكلاس
            style: TextStyle(
              color: Colors.grey[600], // لون النص
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}