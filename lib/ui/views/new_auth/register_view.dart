import 'package:free2play/app/app_sizings.dart';
import 'package:free2play/app/textstyles/textstyle.dart';
import 'package:free2play/core/imports/imports.dart';
import 'package:free2play/ui/views/authentication/widgtes/top_container.dart';
import 'package:free2play/ui/views/new_auth/controller/register_controller.dart';
import 'package:free2play/ui/views/new_auth/forms/register_form.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(RegisterNewController());
    return Scaffold(
        backgroundColor: AppColors.grey,
        resizeToAvoidBottomInset: false,
        body: Stack(
          alignment: Alignment.center,
          children: [
            const TopContainer(),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(left: 15, right: 15, bottom: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GetBuilder<RegisterNewController>(builder: (controller) {
                      return Text(
                        'Welcome! ${controller.firstNameController.text}'.tr,
                        style: globalTextStyle2(
                            fontSize:
                                AppSizing.isMobile(context) ? 18.sp : 14.sp),
                      );
                    }),
                    verticalSpace(10.h),
                    const RegisterForm()
                  ],
                ),
              ),
            )
          ],
        ));
  }
}
