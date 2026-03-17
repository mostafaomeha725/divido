import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/wallet/data/model/deposite_args.dart';
import 'package:divido/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BalanceCardButton extends StatelessWidget {
  const BalanceCardButton({super.key, required this.price});
  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30.r),
      margin: EdgeInsets.symmetric(horizontal: 36.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(27.r),
        color: const Color(0xffdcdcdc),
      ),
      child: Row(
        children: [
          Expanded(
            child: ButtonLeftIcon.icon(
              onPressed: () {
                GoRouter.of(context)
                    .push(
                      Routes.depositScreen,
                      extra: DepositArgs(
                        amount: price,
                        walletCubit: context.read<WalletCubit>(),
                      ),
                    )
                    .then((value) {
                      if (context.mounted) {
                        context.read<WalletCubit>().getWalletData();
                      }
                    });
              },
              text: S().deposit,
              textSize: 16.sp,
              textWeight: FontWeight.w400,
              color: const Color(0xffFF7000),
              height: 52.h,
              child: AppSVG(
                assetName: Assets.withdrawal,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: ButtonLeftIcon.icon(
              onPressed: () {
                // GoRouter.of(
                //   context,
                // ).push(Routes.withdrawScreen, extra: price);
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(S().comingSoon),
                    content: Text(S().thisFeatureIsComingSoon),
                  ),
                );
              },
              text: S().withdraw,
              textColor: const Color(0xffFF7000),
              textSize: 16.sp,
              textWeight: FontWeight.w400,
              color: Colors.white,
              height: 52.h,
              child: AppSVG(assetName: Assets.withdrawal),
            ),
          ),
        ],
      ),
    );
  }
}
