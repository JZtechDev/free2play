import 'package:free2play/core/imports/imports.dart';

class CustomSliver extends StatelessWidget {
  final Widget? appBar;
  const CustomSliver({
    super.key,
    this.appBar,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      toolbarHeight: 45.h,
      collapsedHeight: 45.h,
      expandedHeight: 45.h,
      automaticallyImplyLeading: false,
      pinned: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: appBar,
    );
  }
}
