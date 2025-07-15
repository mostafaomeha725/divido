import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DropdownCard extends StatefulWidget {
  final String initialValue;
  final List<String> items;
  final void Function(String?)? onChanged;

  const DropdownCard({
    super.key,
    required this.initialValue,
    required this.items,
    // ignore: unused_element_parameter
    this.onChanged,
  });

  @override
  State<DropdownCard> createState() => DropdownCardState();
}

class DropdownCardState extends State<DropdownCard> {
  late String selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150.w,
      height: 44.h,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedValue,
            icon: Icon(Icons.keyboard_arrow_down, size: 18.sp),
            style: font14w500.copyWith(color: Colors.black),
            dropdownColor: Colors.white,
            isExpanded: true,
            alignment: Alignment.centerLeft,
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedValue = value);
                widget.onChanged?.call(value);
              }
            },
            items: widget.items
                .map(
                  (e) => DropdownMenuItem<String>(
                    value: e,
                    child: SizedBox(
                      height: 44.h,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: AppText(e, style: font14w500),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
    );
  }
}
