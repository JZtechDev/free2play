import 'dart:developer';

import 'package:free2play/app/textstyles/textstyle.dart';
import 'package:free2play/core/config/global_instances.dart';
import 'package:free2play/core/imports/imports.dart';
import 'package:free2play/ui/components/custom_sliver.dart';
import 'package:free2play/ui/components/drawer.dart';
import 'package:free2play/ui/components/home_appbar.dart';
import 'package:free2play/ui/views/dashboard/controller/dashboard_controller.dart';
import 'package:flutter_svg/svg.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(DashboardController());
    return Scaffold(
        drawer: const DrawerView(),
        extendBody: false,
        resizeToAvoidBottomInset: true,
        backgroundColor: AppColors.grey,
        appBar: const HomeAppBar(title: 'Dashboard'),
        body: CustomScrollView(slivers: [
          CustomSliver(
            appBar: Obx(
              () => SportsTabBar(
                sportsList: controller.sportsList,
                selectedIndex: controller.sportsList
                    .indexWhere((sport) => sport.title == selectedSPort.value),
                onTap: (index) {
                  selectedSPort.value = controller.sportsList[index].title;
                  controller.selectedIndex.value = index;
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                verticalSpace(5.h),
                SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                  child: Column(
                    children: [
                      ...controller.cardsList.map((e) {
                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(e.route);
                            selectedTab.value = e.title.toLowerCase();
                            log(selectedTab.value);
                          },
                          child: Container(
                            width: Get.width,
                            margin: const EdgeInsets.only(
                                bottom: 10, left: 10, right: 10),
                            decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(5),
                                border:
                                    Border.all(color: AppColors.borderColor)),
                            child: Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(15),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SvgPicture.asset(
                                        e.icon,
                                        height: 30,
                                        width: 30,
                                      ),
                                      verticalSpace(30),
                                      Text(
                                        e.title,
                                        style: globalTextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      verticalSpace(10),
                                    ],
                                  ),
                                ),
                                Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: Opacity(
                                      opacity: 0.6,
                                      child: Image.asset(
                                        e.image,
                                        height: 100,
                                      ),
                                    ))
                              ],
                            ),
                          ),
                        );
                      })
                    ],
                  ),
                )
              ],
            ),
          )
        ]));
  }
}
