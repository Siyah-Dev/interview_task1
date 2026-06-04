import 'package:flutter/material.dart';

class CategoryTitle extends StatelessWidget {
  const CategoryTitle({super.key, required this.title, this.hasTrailing = false});
  final String title;
  final bool hasTrailing;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        if (hasTrailing) Icon(Icons.add_circle_outline),
      ],
    );
  }
}
