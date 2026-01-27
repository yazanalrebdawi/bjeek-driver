// import 'dart:ui';

// import 'package:driver_app/src/core/extensions/num_extenstion.dart';
// import 'package:driver_app/src/core/theme/app_colors.dart';
// import 'package:driver_app/src/core/theme/app_fonts.dart';
// import 'package:driver_app/src/core/theme/typography.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class WaitingForOrdersWidget extends StatefulWidget {
//   const WaitingForOrdersWidget({super.key});

//   @override
//   State<WaitingForOrdersWidget> createState() => _WaitingForOrdersWidgetState();
// }

// class _WaitingForOrdersWidgetState extends State<WaitingForOrdersWidget>
//     with TickerProviderStateMixin {
//   late AnimationController _pulseController;
//   late AnimationController _dotController;
//   late List<Animation<double>> _dotAnimations;

//   @override
//   void initState() {
//     super.initState();

//     // Pulse animation for the indicator container
//     _pulseController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     )..repeat(reverse: true);

//     // Dot animation for the three dots
//     _dotController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1200),
//     )..repeat();

//     // Create staggered animations for each dot
//     _dotAnimations = List.generate(
//       3,
//       (index) => Tween<double>(begin: 0.3, end: 1.0).animate(
//         CurvedAnimation(
//           parent: _dotController,
//           curve: Interval(
//             index * 0.2,
//             0.6 + (index * 0.2),
//             curve: Curves.easeInOut,
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _pulseController.dispose();
//     _dotController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       bottom: 0,
//       left: 0,
//       right: 0,
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.7),
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(40.r),
//             topRight: Radius.circular(40.r),
//           ),
//           border: Border(
//             top: BorderSide(color: Colors.white.withOpacity(0.6), width: 1),
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.1),
//               blurRadius: 40,
//               offset: const Offset(0, -8),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(40.r),
//             topRight: Radius.circular(40.r),
//           ),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 16.w),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   // Handle bar
//                   Container(
//                     padding: EdgeInsets.only(top: 12.h, bottom: 4.h),
//                     child: Center(
//                       child: Container(
//                         width: 48.w,
//                         height: 6.h,
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFB4D6BE),
//                           borderRadius: BorderRadius.circular(3.r),
//                         ),
//                       ),
//                     ),
//                   ),
//                   // Main content
//                   Container(
//                     padding: EdgeInsets.symmetric(
//                       vertical: 24.h,
//                       horizontal: 16.w,
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         // Animated indicator with dots
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             // Animated dots container
//                             FadeTransition(
//                               opacity: _pulseController,
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: List.generate(3, (index) {
//                                   return AnimatedBuilder(
//                                     animation: _dotAnimations[index],
//                                     builder: (context, child) {
//                                       return Opacity(
//                                         opacity: _dotAnimations[index].value,
//                                         child: Container(
//                                           width: 6.w,
//                                           height: 6.h,
//                                           margin: EdgeInsets.only(left: 4.w),
//                                           decoration: BoxDecoration(
//                                             color:
//                                                 AppColors.primary500, // #259244
//                                             shape: BoxShape.circle,
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                   );
//                                 }),
//                               ),
//                             ),
//                             SizedBox(width: 24.w),
//                             // Text
//                             Expanded(
//                               child: Text(
//                                 'بانتظار الطلبات...',
//                                 style: AppTextStyles.getBoldStyle(
//                                   fontSize: FontSize.s22,
//                                   color: const Color(0xFF0F172A),
//                                 ).copyWith(height: 1.25),
//                                 textAlign: TextAlign.right,
//                                 textDirection: TextDirection.rtl,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
