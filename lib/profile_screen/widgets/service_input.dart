import 'package:flutter/material.dart';

class ServiceInput extends StatefulWidget {
  const ServiceInput({super.key});

  @override
  State<ServiceInput> createState() => _ServiceInputState();
}

class _ServiceInputState extends State<ServiceInput> {
  final List<String> skills = ['Filled', 'Filled', 'Filled', 'Filled'];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF67B4EE)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                skills.add('Filled');
              });
            },
            child: const Icon(Icons.add_circle_outline, color: Color(0xFF67B4EE), size: 28),
          ),

          ...skills.asMap().entries.map((entry) {
            int index = entry.key;
            String skill = entry.value;

            return Chip(
              label: Text(skill, style: const TextStyle(fontSize: 14)),
              backgroundColor: const Color(0xFFF2F5FC),
              deleteIcon: const Icon(Icons.cancel_outlined, size: 18, color: Color(0xFF67B4EE)),
              onDeleted: () {
                setState(() {
                  skills.removeAt(index);
                });
              },
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            );
          }),
        ],
      ),
    );
  }
}
