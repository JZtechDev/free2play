import 'package:free2play/app/app_images/app_images.dart';
import 'package:free2play/core/imports/imports.dart';
import 'package:free2play/model/sports_type.dart';
import 'package:free2play/ui/views/dashboard/models/cards_model.dart';

class DashboardController extends GetxController {
  RxList<Sport> sportsList = <Sport>[
    Sport(title: 'BB', icon: AppImages.baseketball, name: 'B-ball'),
    Sport(title: 'FB', icon: AppImages.footballsvg, name: 'Football'),
    Sport(title: 'CR', icon: AppImages.cricket, name: 'Crick'),
    Sport(title: 'AF', icon: AppImages.americanFootballsvg, name: 'Football'),
    Sport(title: 'BL', icon: AppImages.baseballsvg, name: 'Base'),
    Sport(title: 'HK', icon: AppImages.iceHockeysvg, name: 'Hockey'),
  ].obs;

  RxInt selectedIndex = 0.obs;
  double scrollOffset = 0.0;

  List<Cards> cardsList = [
    Cards(
      image: 'assets/images/dashboardcards.png',
      title: 'Create a Team',
      subtitle:
          'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
      icon: AppImages.howItWork,
      route: AppRoutes.home,
    ),
    Cards(
      image: 'assets/images/dashboardcards.png',
      title: 'Match Center',
      subtitle:
          'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
      icon: AppImages.matchCenter,
      route: AppRoutes.matchCenter,
    ),
    Cards(
      image: 'assets/images/dashboardcards.png',
      title: 'Leaderboard',
      subtitle:
          'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
      icon: AppImages.leaderboard,
      route: AppRoutes.leaderboard,
    ),
    Cards(
      image: 'assets/images/dashboardcards.png',
      title: 'How it works',
      subtitle:
          'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
      icon: AppImages.howItWork,
      route: AppRoutes.howItWorks,
    ),
    Cards(
      image: 'assets/images/dashboardcards.png',
      title: 'My Teams',
      subtitle:
          'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
      icon: AppImages.myTeam,
      route: AppRoutes.myTeams,
    ),
    Cards(
        image: 'assets/images/dashboardcards.png',
        title: 'My Contest',
        subtitle:
            'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
        icon: AppImages.myTeam,
        route: AppRoutes.myContestView),
    Cards(
        image: 'assets/images/dashboardcards.png',
        title: 'Friends',
        subtitle:
            'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
        icon: AppImages.friends,
        route: AppRoutes.friendsView),
    Cards(
        image: 'assets/images/dashboardcards.png',
        title: 'Players',
        subtitle:
            'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
        icon: AppImages.friends,
        route: AppRoutes.playersView),
    Cards(
        image: 'assets/images/dashboardcards.png',
        title: 'Teams',
        subtitle:
            'Amet id felis ut nulla eget vitae. Tortor, risus lacus, cras elementum commodo metus. Sed velit varius tortor amet, adipiscing in.',
        icon: AppImages.friends,
        route: AppRoutes.teamsView),
  ];
}
