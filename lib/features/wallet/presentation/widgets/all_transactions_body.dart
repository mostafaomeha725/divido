import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/core/widgets/default_app_bar.dart';
import 'package:divido/features/wallet/data/model/all_transactions_response.dart';
import 'package:divido/features/wallet/presentation/widgets/latest_activity_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllTransactionsBody extends StatelessWidget {
  const AllTransactionsBody({super.key, this.allTransactionsData});

  final AllTransactionsData? allTransactionsData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(title: S().view_all_transactions),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Display recent transactions from API
            if (allTransactionsData?.transactions.isNotEmpty == true)
              ...allTransactionsData!.transactions.map(
                (transaction) => LatestActivityCard(
                  amount: transaction.amount.toStringAsFixed(2),
                  date: transaction.transactionDate,
                  type: transaction.type,
                  isDeposit: transaction.type.toLowerCase() != 'withdrawal',
                ),
              )
            else
              Padding(
                padding: EdgeInsets.only(top: 16.h),
                child: Center(
                  child: Column(
                    children: [
                      AppSVG(assetName: Assets.noActivity),
                      SizedBox(height: 16.h),
                      AppText(
                        S().noActivityYet,
                        style: font20w700.copyWith(
                          color: const Color(0xFF1E1E1E),
                        ),
                        alignment: AlignmentDirectional.center,
                      ),
                      SizedBox(height: 8.h),
                      AppText(
                        S().recentTransactionsPlaceholder,
                        style: font16w400.copyWith(
                          color: const Color(0xFF8A8A8A),
                        ),
                        textAlign: TextAlign.center,
                        alignment: AlignmentDirectional.center,
                      ),
                    ],
                  ),
                ),
              ),

            SizedBox(height: 22.h),
          ],
        ),
      ),
    );
  }
}
