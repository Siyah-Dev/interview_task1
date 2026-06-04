import 'package:flutter/material.dart';
import 'package:test1/core/utils/app_input_decoration.dart';
import 'package:test1/profile_screen/widgets/field_title.dart';

class AppTextformField extends StatelessWidget {
  const AppTextformField({
    super.key,
    this.title,
    this.hint,
    this.minimumLine,
    this.maxLine,
    this.hasTrailing = false,
  });
  final String? title;
  final String? hint;
  final int? minimumLine;
  final int? maxLine;
  final bool hasTrailing;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,

      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                if (hasTrailing) Icon(Icons.add_circle_outline),
                FieldTitle(title: title!),
              ],
            ),
          ),
        TextFormField(
          decoration: AppInputDecoration.primary(hintText: hint),
          minLines: minimumLine,
          maxLines: maxLine,
        ),
      ],
    );
  }
}
