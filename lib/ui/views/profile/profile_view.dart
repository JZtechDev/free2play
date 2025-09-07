import 'package:free2play/app/app_colors/app_colors.dart';
import 'package:free2play/ui/components/inner_appbar.dart';
import 'package:free2play/ui/helpers/commons.dart';
import 'package:free2play/ui/views/profile/controller/profile_controller.dart';
import 'package:free2play/ui/views/profile/widgets/profile_image.dart';
import 'package:free2play/ui/views/profile/widgets/profile_tiles.dart';
import 'package:free2play/ui/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());
    return Scaffold(
        appBar: const AppBarInner(
          title: 'Profile',
        ),
        backgroundColor: AppColors.grey,
        body: Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              const ProfileImage(),
              verticalSpace(10.h),
              const ProfileTiles(),
              const Spacer(),
              PrimaryButton(
                  buttonText: 'Logout'.tr,
                  onPressed: () => controller.logout(),
                  isEnabled: true),
            ],
          ),
        ));
  }
}
