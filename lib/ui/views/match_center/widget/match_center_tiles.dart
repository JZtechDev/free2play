import 'package:free2play/app/app_colors/app_colors.dart';
import 'package:free2play/app/textstyles/textstyle.dart';
import 'package:free2play/model/match_center_model.dart';
import 'package:free2play/ui/helpers/commons.dart';
import 'package:free2play/ui/helpers/replace_svg_with_png.dart';
import 'package:free2play/ui/views/match_center/controller/match_center_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MatchCenterTiles extends GetView<MatchCenterController> {
  final PastMatches matches;
  const MatchCenterTiles({super.key, required this.matches});

  @override
  Widget build(BuildContext context) {
    Get.put(MatchCenterController());
    return LayoutBuilder(builder: (context, constraints) {
      double maxWidth = constraints.maxWidth;
      return Column(
        children: [
          Container(
            width: Get.width,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(5.r),
            ),
            child: Padding(
              padding: EdgeInsets.only(top: 5.h, left: 5.w, right: 5.w),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.grey,
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: 5.h, left: 5.w, right: 5.w, bottom: 5.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10.w),
                                height: maxWidth > 600 ? 55.h : 60.h,
                                width: maxWidth > 600 ? 55.w : 60.w,
                                decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius:
                                        BorderRadius.circular(8.33.r)),
                                child: matches.homeImageUrl == null ||
                                        matches.homeImageUrl!.isEmpty
                                    ? Container()
                                    : controller.selectedSport.value == 'CR'
                                        ? Image.network(
                                            replaceSvgWithPng(
                                                matches.homeImageUrl!),
                                            height: 35.h,
                                            width: 35.w,
                                          )
                                        : matches.homeImageUrl!.endsWith('.svg')
                                            ? SvgPicture.network(
                                                matches.homeImageUrl!,
                                                height: 35.h,
                                                width: 35.w,
                                              )
                                            : Image.network(
                                                matches.homeImageUrl!,
                                                height: 35.h,
                                                width: 35.w,
                                              ),
                              ),
                              horizontalSpace(10.w),
                              SizedBox(
                                width: maxWidth > 600 ? 60.w : 80.w,
                                child: Text(
                                  matches.home ?? '',
                                  style: globalTextStyle2(
                                      fontSize: maxWidth > 600 ? 10.sp : 12.sp,
                                      color: AppColors.dark,
                                      fontWeight: FontWeight.w500),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          Row(children: [
                            SizedBox(
                              width: maxWidth > 600 ? 60.w : 80.w,
                              child: Text(
                                textAlign: TextAlign.end,
                                matches.away ?? '',
                                style: globalTextStyle2(
                                    fontSize: maxWidth > 600 ? 10.sp : 12.sp,
                                    color: AppColors.dark,
                                    fontWeight: FontWeight.w500),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            horizontalSpace(10.w),
                            Container(
                              padding: EdgeInsets.all(10.w),
                              height: maxWidth > 600 ? 55.h : 60.h,
                              width: maxWidth > 600 ? 55.w : 60.w,
                              decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(8.33.r)),
                              child: matches.awayImageUrl == null ||
                                      matches.awayImageUrl!.isEmpty
                                  ? Container()
                                  : controller.selectedSport.value == 'CR'
                                      ? Image.network(
                                          replaceSvgWithPng(
                                              matches.awayImageUrl!),
                                          height: 35.h,
                                          width: 35.w,
                                        )
                                      : matches.awayImageUrl!.endsWith('.svg')
                                          ? SvgPicture.network(
                                              matches.awayImageUrl!,
                                              height: 35.h,
                                              width: 35.w,
                                            )
                                          : Image.network(
                                              matches.awayImageUrl!,
                                              height: 35.h,
                                              width: 35.w,
                                            ),
                            ),
                          ])
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        top: 5.h, left: 5.w, right: 5.w, bottom: 5.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(matches.competitionName ?? '',
                            style: globalTextStyle2(
                                fontSize: maxWidth > 600 ? 8.sp : 10.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textGray),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                        Row(
                          children: [
                            SvgPicture.asset(
                              'assets/icons/clock.svg',
                              // ignore: deprecated_member_use
                              color: Colors.red,
                              height: 16.h,
                              width: 16.w,
                            ),
                            horizontalSpace(5.w),
                            Text(
                                matches.start != null
                                    ? DateFormat('d MMM hh:mm a').format(
                                        DateTime.parse(matches.start ?? '')
                                            .toLocal())
                                    : '',
                                style: globalTextStyle2(
                                    fontSize: maxWidth > 600 ? 8.sp : 10.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.red),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          verticalSpace(5.h),
        ],
      );
    });
  }
}
