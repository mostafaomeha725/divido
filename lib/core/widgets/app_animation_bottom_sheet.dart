// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:lottie/lottie.dart';
// import '/core/extensions/ext.dart';
// import '/core/extensions/language.dart';
// import '/core/styles/dimensions.dart';
// import '/core/styles/styles.dart';
// import '/core/widgets/custom_text.dart';

// import '../constants/app_assets_paths.dart';

// class AppAnimationBottomSheet extends StatelessWidget {
//   const AppAnimationBottomSheet({
//     super.key,
//     required this.content,
//     required this.lottiePath,
//     required this.lottieHeight,
//     this.haveUpperLottie = true,
//   });

//   final String content;
//   final String lottiePath;
//   final double lottieHeight;
//   final bool haveUpperLottie;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         haveUpperLottie
//             ? Lottie.asset(AppAssetPaths.lottieConfetti)
//             : const SizedBox(),
//         Container(
//           padding: EdgeInsets.all(AppDimensions.defaultPadding / 2),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(AppDimensions.defaultRadius),
//               topRight: Radius.circular(AppDimensions.defaultRadius),
//             ),
//           ),
//           child: Row(
//             mainAxisSize: MainAxisSize.max,
//             children: [
//               40.wSpace,
//               Lottie.asset(
//                 lottiePath,
//                 height: lottieHeight.h,
//               ),
//               12.wSpace,
//               content
//                   .tr()
//                   .toCustomText(
//                     style: font18Black700,
//                     maxLines: 4,
//                     alignment: AlignmentDirectional.center,
//                     textAlign: TextAlign.center,
//                   )
//                   .expanded,
//             ],
//           ),
//         )
//       ],
//     );
//   }
// }
