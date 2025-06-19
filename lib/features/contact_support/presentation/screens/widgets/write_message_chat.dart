import 'package:divido/core/widgets/app_form_field.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WriteMessageChat extends StatelessWidget {
  const WriteMessageChat({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Padding(
      padding: EdgeInsets.all(12.r),
      child: Row(
        children: [
          Expanded(
            child: AppFormField(
              fillColor: const Color(0xffececec),
              controller: controller,
              hintText: S().enterYourMessage,
              radius: 12.r,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xffFF7000),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: IconButton(
              icon: Icon(Icons.send, color: Colors.white, size: 20.sp),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
