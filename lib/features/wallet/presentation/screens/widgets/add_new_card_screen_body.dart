import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/card_number_Input_formatter.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/expiry_date_formatter.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/text_field_add_credit_card.dart';
import 'package:divido/features/wallet/presentation/screens/widgets/validation_credit_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddNewCardScreenBody extends StatefulWidget {
  const AddNewCardScreenBody({super.key});

  @override
  State<AddNewCardScreenBody> createState() => _AddNewCardScreenBodyState();
}

class _AddNewCardScreenBodyState extends State<AddNewCardScreenBody> {
  final _formKey = GlobalKey<FormState>();
  final _validation = ValidationCreditCard();

  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';

  final _cardNumberFormatter = FilteringTextInputFormatter.allow(
    RegExp(r'\d+'),
  );
  final _cardNumberMask = CardNumberInputFormatter();
  final _expiryDateFormatter = ExpiryDateFormatter();

  final _cardNumberNode = FocusNode();
  final _cardHolderNode = FocusNode();
  final _cvvNode = FocusNode();
  final _expiryNode = FocusNode();

  @override
  void dispose() {
    _cardNumberNode.dispose();
    _cardHolderNode.dispose();
    _cvvNode.dispose();
    _expiryNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  SizedBox(height: 8.h),
                  AppText(S().cardNumber, style: _labelStyle),
                  SizedBox(height: 8.h),
                  TextFieldAddCreditCard(
                    hint: 'XXXX XXXX XXXX XXXX',
                    focusNode: _cardNumberNode,
                    nextFocus: _cardHolderNode,
                    icon: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppSVG(assetName: Assets.visaLogo, height: 24.h),
                          SizedBox(width: 8.w),
                          AppSVG(
                            assetName: Assets.mastercardLogo,
                            height: 24.h,
                          ),
                        ],
                      ),
                    ),
                    onChanged: (val) => cardNumber = val,
                    validator: _validation.validateCardNumber,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      _cardNumberFormatter,
                      _cardNumberMask,
                      LengthLimitingTextInputFormatter(19),
                    ],
                    maxLengthToNextFocus: 19,
                  ),
                  SizedBox(height: 16.h),
                  AppText(S().cardholderName, style: _labelStyle),
                  SizedBox(height: 8.h),
                  TextFieldAddCreditCard(
                    hint: S().placeholderName,
                    focusNode: _cardHolderNode,
                    nextFocus: _cvvNode,
                    onChanged: (val) => cardHolderName = val,
                    validator: _validation.requiredValidator,
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(S().cvv, style: _labelStyle),
                            SizedBox(height: 8.h),
                            TextFieldAddCreditCard(
                              hint: 'CVV',
                              focusNode: _cvvNode,
                              nextFocus: _expiryNode,
                              prefixIcon: Icon(Icons.credit_card, size: 18.sp),
                              onChanged: (val) => cvvCode = val,
                              validator: _validation.validateCVV,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(3),
                              ],
                              maxLengthToNextFocus: 3,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(S().expirationDate, style: _labelStyle),
                            SizedBox(height: 8.h),
                            TextFieldAddCreditCard(
                              hint: 'MM/YY',
                              focusNode: _expiryNode,
                              onChanged: (val) => expiryDate = val,
                              validator: _validation.validateExpiryDate,
                              keyboardType: TextInputType.datetime,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                  RegExp(r'\d|/'),
                                ),
                                LengthLimitingTextInputFormatter(5),
                                _expiryDateFormatter,
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AppButton(
              text: S().addCard,
              textSize: 18.sp,
              textColor: Colors.white,
              textWeight: FontWeight.w500,
              color: const Color(0xFFFF7000),
              radius: 12.r,
              height: 50.h,
              onPressed: () {
                setState(() {
                  _validation.shouldValidate = true;
                });

                final isValid = _formKey.currentState!.validate();
                if (!isValid) return;
              },
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  final TextStyle _labelStyle = font16w700;
}
