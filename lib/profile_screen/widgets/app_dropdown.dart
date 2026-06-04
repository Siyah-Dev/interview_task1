import 'package:flutter/material.dart';
import 'package:test1/core/utils/app_input_decoration.dart';

class AppDropDown extends StatelessWidget {
  const AppDropDown({
    super.key,
    required this.value,
    required this.itemList,
    required this.onChanged,
  });
  final String value;
  final List<String> itemList;
  final void Function(String?) onChanged;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      items: itemList.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged.call,
      decoration: AppInputDecoration.primary(),
    );
  }
}
