import 'package:free2play/app/app_images/app_images.dart';
import 'package:free2play/app/app_sizings.dart';
import 'package:free2play/app/textstyles/textstyle.dart';
import 'package:free2play/core/imports/imports.dart';
import 'package:free2play/ui/views/authentication/controller/otp_controller.dart';
import 'package:free2play/ui/views/authentication/widgtes/auth%20forms/otp_form.dart';
import 'package:free2play/ui/views/team_name/widgets/team_name_lines.dart';
import 'package:free2play/ui/widgets/custom_asset_image.dart';
import 'package:free2play/ui/widgets/primary_button.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OtpView extends GetView<OtpController> {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OtpController());
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: LayoutBuilder(builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        return Stack(
          children: [
            const LineContainer(),
            Align(
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  verticalSpace(maxWidth > 600 ? 50.h : 100.h),
                  CustomAssetsImage(
                    imagePath: AppImages.logo,
                    height: maxWidth > 600 ? 65.h : 50.h,
                    width: maxWidth > 600 ? 65.w : 50.w,
                  ),
                  verticalSpace(50.h),
                  const OtpForm(),
                  verticalSpace(10.h),
                  Obx(() {
                    return controller.resenOtp.value == true
                        ? Column(
                            children: [
                              Text(
                                'Did not receive the OTP?'.tr,
                                style: globalTextStyle2(
                                    fontSize: AppSizing.isMobile(context)
                                        ? 12.sp
                                        : 8.sp,
                                    color: AppColors.textGray),
                              ),
                              Obx(
                                () => RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Request New one in '.tr,
                                        style: globalTextStyle2(
                                            fontSize:
                                                AppSizing.isMobile(context)
                                                    ? 12.sp
                                                    : 8.sp,
                                            color: AppColors.textGray),
                                      ),
                                      TextSpan(
                                        text: controller.countdown.value
                                            .toString(),
                                        style: globalTextStyle2(
                                            fontSize:
                                                AppSizing.isMobile(context)
                                                    ? 12.sp
                                                    : 8.sp,
                                            color: AppColors.dark,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          )
                        : Container();
                  })
                ],
              ),
            ),
            Positioned(
              bottom: 20.h,
              right: 10.h,
              left: 10.h,
              child: Column(
                children: [
                  Obx(
                    () {
                      return controller.resenOtp.value == false
                          ? PrimaryButton(
                              buttonText: 'Resend'.tr,
                              onPressed: () {
                                controller.resendOTP();
                              },
                              isEnabled: true,
                              backgroundColor: AppColors.grey,
                              textColor: AppColors.dark,
                            )
                          : Container();
                    },
                  ),
                  verticalSpace(10.h),
                  PrimaryButton(
                      buttonText: 'Submit'.tr,
                      onPressed: () {
                        controller.signUp();
                      },
                      isEnabled: true),
                  verticalSpace(10.h),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Facing Issue? '.tr,
                          style: globalTextStyle2(
                              fontSize:
                                  AppSizing.isMobile(context) ? 12.sp : 8.sp,
                              color: AppColors.textGray),
                        ),
                        TextSpan(
                          text: 'Contact us'.tr,
                          style: globalTextStyle2(
                              fontSize:
                                  AppSizing.isMobile(context) ? 12.sp : 8.sp,
                              color: AppColors.dark,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
