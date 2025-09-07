import 'package:free2play/app/app_images/app_images.dart';
import 'package:free2play/core/config/global_instances.dart';
import 'package:free2play/core/imports/imports.dart';
import 'package:free2play/model/sports_type.dart';

class PlaySportypickResponsesController extends GetxController {
  RxString selectedSport = 'BB'.obs;
  RxInt selectedIndex = 0.obs;
  RxList<Sport> sportsList = <Sport>[
    Sport(title: 'BB', icon: AppImages.baseketball, name: 'B-ball'),
    Sport(title: 'FB', icon: AppImages.footballsvg, name: 'Football'),
    Sport(title: 'CR', icon: AppImages.cricket, name: 'Crick'),
    Sport(title: 'AF', icon: AppImages.americanFootballsvg, name: 'Football'),
    Sport(title: 'BL', icon: AppImages.baseballsvg, name: 'Base'),
    Sport(title: 'HK', icon: AppImages.iceHockeysvg, name: 'Hockey'),
  ].obs;

  @override
  void onInit() {
    selectedSport.value = selectedSPort.value;
    super.onInit();
  }
}
