import 'package:free2play/core/imports/imports.dart';
import 'package:free2play/model/my_teams_model.dart';
import 'package:free2play/ui/components/inner_appbar.dart';
import 'package:free2play/ui/views/my_teams/controller/my_teams_controller.dart';
import 'package:free2play/ui/views/my_teams/widgets/team_stats.dart';

class TeamStatsView extends GetView<MyTeamsController> {
  final MyTeamsModel myTeams;
  const TeamStatsView({super.key, required this.myTeams});

  @override
  Widget build(BuildContext context) {
    Get.put(MyTeamsController());
    return Scaffold(
        backgroundColor: AppColors.grey,
        appBar: const AppBarInner(title: ''),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 20.h),
                child: TeamStatistics(
                  myTeams: myTeams,
                ),
              ),
            ],
          ),
        ));
  }
}
