import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCheckboxTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget content;

  const CustomCheckboxTile({
    super.key,
    required this.value,
    required this.onChanged,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Checkbox(
            value: value,
            activeColor: const Color(0xffFF7000),
            onChanged: (val) => onChanged(val ?? false),
          ),
          SizedBox(width: 8.w),
          Expanded(child: content),
        ],
      ),
    );
  }
}
