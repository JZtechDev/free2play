import 'package:free2play/app/app_images/app_images.dart';
import 'package:free2play/app/app_sizings.dart';
import 'package:free2play/app/textstyles/textstyle.dart';
import 'package:free2play/core/imports/imports.dart';
import 'package:free2play/ui/views/new_auth/basic_info_view.dart';
import 'package:free2play/ui/widgets/custom_asset_image.dart';
import 'package:free2play/ui/widgets/primary_button.dart';
import 'package:flutter_svg/svg.dart';

class NewAuthView extends StatelessWidget {
  const NewAuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.grey,
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding:
              const EdgeInsets.only(top: 100, left: 20, right: 20, bottom: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomAssetsImage(
                imagePath: AppImages.logo,
                height: 120,
                width: 250,
              ),
              verticalSpace(30.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: Get.width * 0.1),
                child: Text(
                  'onBoardingLabel'.tr,
                  style: globalTextStyle(
                      fontSize: AppSizing.isMobile(context) ? 21.sp : 16.sp,
                      color: AppColors.dark,
                      fontWeight: FontWeight.w600),
                ),
              ),
              const Spacer(),
              PrimaryButton(
                  buttonText: 'Open An Account'.tr,
                  onPressed: () {
                    Get.to(() => const BasicInfoView());
                  },
                  isEnabled: true),
              verticalSpace(20.h),
              PrimaryButton(
                  backgroundColor: AppColors.secondary,
                  buttonText: 'Already a customer? Login'.tr,
                  onPressed: () {
                    Get.toNamed(AppRoutes.loginView);
                  },
                  isEnabled: true)
            ],
          ),
        ));
  }
}
