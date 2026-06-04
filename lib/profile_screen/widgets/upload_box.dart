import 'package:flutter/material.dart';

class UploadBox extends StatelessWidget {
  const UploadBox({super.key, required this.height, required this.child, this.width});
  final double height;
  final Widget child;
  final double? width;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue.shade200),
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }
}
