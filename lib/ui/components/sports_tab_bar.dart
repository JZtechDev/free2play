import 'dart:developer';

import 'package:free2play/app/textstyles/textstyle.dart';
import 'package:free2play/core/config/global_instances.dart';
import 'package:free2play/core/imports/imports.dart';
import 'package:free2play/model/sports_type.dart';

class SportsTabBar extends StatelessWidget {
  final List<Sport> sportsList;
  final int selectedIndex;
  final Function(int) onTap;
  final Color backgroundColor;
  final Color selectedColor;
  const SportsTabBar({
    super.key,
    required this.sportsList,
    required this.selectedIndex,
    required this.onTap,
    this.backgroundColor = Colors.black,
    this.selectedColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    void navigateToHome() {
      if (selectedTab.value != 'create a team') {
        Get.offAllNamed(AppRoutes.home);
        log(selectedSPort.value);
        selectedTab.value = 'create a team';
      }
    }

    return LayoutBuilder(builder: (context, constraints) {
      double maxWidth = constraints.maxWidth;
      final double containerWidth = maxWidth > 600 ? 40.w : 52.w;
      final double containerHeight = maxWidth > 600 ? 40.h : 40.h;
      final double totalWidth = containerWidth * sportsList.length;
      final double leftOffset = containerWidth * selectedIndex;

      return GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity != null) {
            if (details.primaryVelocity! > 0) {
              // Swipe Right
              if (selectedIndex > 0) {
                onTap(selectedIndex - 1);
              }
            } else if (details.primaryVelocity! < 0) {
              // Swipe Left
              if (selectedIndex < sportsList.length - 1) {
                onTap(selectedIndex + 1);
              }
            }
          }
        },
        child: Container(
          padding: const EdgeInsets.only(top: 2, bottom: 2),
          alignment: Alignment.center,
          width: Get.width,
          color: AppColors.dark,
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 500),
                left: (Get.width - totalWidth) / 2 + leftOffset,
                top: 0,
                child: Container(
                  alignment: Alignment.center,
                  width: containerWidth,
                  height: containerHeight,
                  decoration: BoxDecoration(
                    color: selectedColor,
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  sportsList.length,
                  (index) {
                    Sport sport = sportsList[index];
                    bool isSelected = index == selectedIndex;
                    return SingleChildScrollView(
                      child: GestureDetector(
                        onTap: () {
                          onTap(index);
                          navigateToHome();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          width: containerWidth,
                          height: containerHeight,
                          //color: Colors.transparent,
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 300),
                            opacity: isSelected ? 1.0 : 0.5,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  sport.icon,
                                  height: maxWidth > 600 ? 15.h : 20.h,
                                ),
                                verticalSpace(1.h),
                                Text(
                                  sport.name!,
                                  style: globalTextStyle(
                                    fontSize: maxWidth > 600 ? 7.sp : 10.sp,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected
                                        ? backgroundColor
                                        : selectedColor,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
