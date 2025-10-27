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
                  isDeposit:
                      transaction.type.toLowerCase() != 'withdrawal',
                ),
              )
            else
              // Show placeholder when no transactions
              const Text('No transactions yet'),

            SizedBox(height: 22.h),
          ],
        ),
      ),
    );
  }
}
