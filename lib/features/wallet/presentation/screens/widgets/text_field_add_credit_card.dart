import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextFieldAddCreditCard extends StatelessWidget {
  const TextFieldAddCreditCard({
    super.key,
    required this.hint,
    required this.onChanged,
    this.focusNode,
    this.nextFocus,
    this.icon,
    this.prefixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.maxLengthToNextFocus,
  });

  final String hint;
  final Function(String) onChanged;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final Widget? icon;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLengthToNextFocus;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: prefixIcon,
        suffixIcon: icon != null
            ? Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: icon,
              )
            : null,
        filled: true,
        fillColor: Color(0xfff9fafa),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      onChanged: (val) {
        onChanged(val);
        if (maxLengthToNextFocus != null &&
            val.length == maxLengthToNextFocus &&
            nextFocus != null) {
          FocusScope.of(context).requestFocus(nextFocus!);
        }
      },
      validator: validator,
    );
  }
}
