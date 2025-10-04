import 'package:country_picker/country_picker.dart';
import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/light_colors.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_form_field.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddNewBankScreenBody extends StatefulWidget {
  const AddNewBankScreenBody({super.key});

  @override
  State<AddNewBankScreenBody> createState() => _AddNewBankScreenBodyState();
}

class _AddNewBankScreenBodyState extends State<AddNewBankScreenBody> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController countryController = TextEditingController();
  final TextEditingController accountHolderController = TextEditingController();
  final TextEditingController ibanController = TextEditingController();

  String? selectedBank;

  final List<Map<String, String>> banks = [
    {'name': S().banqueMisr, 'logo': Assets.mastercardLogo},
    {'name': S().cib, 'logo': Assets.mastercardLogo},
  ];

  @override
  void initState() {
    super.initState();
    selectedBank = banks.first['name'];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Form(
        key: _formKey,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppText(S().country, style: font16w700),
                      SizedBox(height: 8.h),
                      AppFormField(
                        fillColor: const Color(0xfff9fafa),
                        controller: countryController,
                        hintText: S().selectCountry,
                        readOnly: true,
                        onTap: () {
                          showCountryPicker(
                            context: context,
                            onSelect: (country) {
                              countryController.text = country.name;
                            },
                          );
                        },
                        suffixIcon: const Icon(Icons.arrow_drop_down),
                        validator: (val) => val == null || val.isEmpty
                            ? S().thisFieldIsRequired
                            : null,
                      ),
                      SizedBox(height: 24.h),

                      AppText(S().bank, style: font16w700),
                      SizedBox(height: 8.h),
                      DropdownButtonFormField<String>(
                        iconEnabledColor: Colors.black,
                        initialValue: selectedBank,
                        isExpanded: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color(0xfff9fafa),
                          contentPadding: EdgeInsets.all(15.h),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(
                              color: AppLightColors.formFieldBorder,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                            borderSide: BorderSide(
                              color: AppLightColors.formFieldBorder,
                            ),
                          ),
                        ),
                        items: banks.map((bank) {
                          return DropdownMenuItem(
                            value: bank['name'],
                            child: Row(
                              children: [
                                AppSVG(assetName: bank['logo']!, height: 24.h),
                                SizedBox(width: 10.w),
                                AppText(bank['name']!),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (val) {
                          setState(() {
                            selectedBank = val;
                          });
                        },
                      ),
                      SizedBox(height: 24.h),

                      AppText(S().accountHolderName, style: font16w700),
                      SizedBox(height: 8.h),
                      AppFormField(
                        fillColor: const Color(0xfff9fafa),
                        controller: accountHolderController,
                        hintText: S().enterAccountHolder,
                        validator: (val) => val == null || val.isEmpty
                            ? S().thisFieldIsRequired
                            : null,
                      ),
                      SizedBox(height: 24.h),

                      AppText(S().iban, style: font16w700),
                      SizedBox(height: 8.h),
                      AppFormField(
                        fillColor: const Color(0xfff9fafa),
                        controller: ibanController,
                        hintText: S().enterIban,
                        validator: (val) => val == null || val.isEmpty
                            ? S().thisFieldIsRequired
                            : null,
                      ),

                      const Spacer(),

                      AppButton(
                        text: S().saveCard,
                        height: 50.h,
                        radius: 12.r,
                        textColor: Colors.white,
                        color: const Color(0xffFF7000),
                        textSize: 18.sp,
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            // Submit
                          }
                        },
                      ),
                      SizedBox(height: 28.h),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
