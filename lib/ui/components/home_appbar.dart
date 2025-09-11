import 'package:free2play/app/app%20routes/app_routes.dart';
import 'package:free2play/app/app_colors/app_colors.dart';
import 'package:free2play/app/app_images/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:free2play/ui/widgets/custom_asset_image.dart';
import 'package:get/get.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color backgroundColor;
  final List<Widget>? actions;

  final double? iconheight;
  final double? iconwidth;

  const HomeAppBar({
    super.key,
    required this.title,
    this.backgroundColor = AppColors.white,
    this.actions,
    this.iconheight = 13.5,
    this.iconwidth = 19.5,
  });

  @override
  Widget build(BuildContext context) {
    double appBarHeight = 0.1.sh;

    if (ScreenUtil().screenWidth >= 600) {
      appBarHeight = 0.08.sh;
    }

    return LayoutBuilder(builder: (context, constraints) {
      double maxWidth = constraints.maxWidth;
      return PreferredSize(
        preferredSize: Size.fromHeight(appBarHeight),
        child: AppBar(
          foregroundColor: AppColors.white,
          surfaceTintColor: AppColors.white,
          centerTitle: true,
          elevation: 0,
          bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(
                decoration: const BoxDecoration(
                    border: Border(
                  bottom: BorderSide(color: AppColors.borderColor, width: 1),
                )),
              )),
          leading: Padding(
            padding: EdgeInsets.only(
                left: 7,
                top: maxWidth >= 600 ? 14 : 7,
                bottom: maxWidth >= 600 ? 0 : 7),
            child: GestureDetector(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: SvgPicture.asset(
                AppImages.menu,
                height: 17.h,
                width: 17.w,
              ),
            ),
          ),
          backgroundColor: backgroundColor,
          title: Padding(
            padding: EdgeInsets.only(
              bottom: maxWidth > 600 ? 0 : 10,
              top: maxWidth > 600 ? 7 : 0,
            ),
            child: CustomAssetsImage(
              imagePath: AppImages.logo,
              height: 40,
              width: 100,
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(
                right: 10,
                top: maxWidth > 600 ? 14 : 0,
              ),
              child: GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.profile),
                child: Container(
                    margin: EdgeInsets.only(bottom: 2.h),
                    padding: const EdgeInsets.only(
                        left: 10, right: 10, top: 6, bottom: 6),
                    decoration: BoxDecoration(
                      color: AppColors.grey,
                      borderRadius: BorderRadius.circular(5.r),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: SvgPicture.asset(
                      AppImages.userIcon,
                      height: 17.h,
                      width: 17.w,
                    )),
              ),
            ),
          ],
        ),
      );
    });
  }

  @override
  Size get preferredSize => Size.fromHeight(0.06.sh);
}
