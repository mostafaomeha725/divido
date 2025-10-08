import 'package:country_picker/country_picker.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhoneNumberTextField extends StatefulWidget {
  const PhoneNumberTextField({
    super.key,
    required this.phonecontroller,
    required this.onCountrySelected,
  });
  final TextEditingController phonecontroller;
  final Function(Country) onCountrySelected;

  @override
  State<PhoneNumberTextField> createState() =>
      _PhoneNumberTextFieldState();
}

class _PhoneNumberTextFieldState extends State<PhoneNumberTextField> {
  Country selectedCountry = Country(
    phoneCode: "20",
    countryCode: "EG",
    e164Sc: 0,
    geographic: true,
    level: 1,
    name: "Egypt",
    example: "Egypt",
    displayName: "Egypt",
    displayNameNoCountryCode: "EG",
    e164Key: "",
  );

  @override
  Widget build(BuildContext context) {
    return AppFormField(
      controller: widget.phonecontroller,
      hintText: '1234 567 890',
      keyboardType: TextInputType.phone,
      fillColor: Colors.grey.shade200,
      borderColor: Colors.transparent,

      contentPadding: EdgeInsets.symmetric(
        vertical: 24.h,
        horizontal: 16.w,
      ),
      prefixIcon: InkWell(
        onTap: () {
          showCountryPicker(
            context: context,
            showPhoneCode: true,
            onSelect: (Country country) {
              setState(() {
                selectedCountry = country;
                widget.onCountrySelected(country);
              });
            },
          );
        },
        child: Container(
          margin: EdgeInsets.only(left: 12.w, right: 12.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "${selectedCountry.flagEmoji} +${selectedCountry.phoneCode}",
                style: font16w500,
              ),
              SizedBox(width: 8.w),
            ],
          ),
        ),
      ),
    );
  }
}
