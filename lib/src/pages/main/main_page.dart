import 'package:auto_route/auto_route.dart';
import 'package:letshare/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/widget/app_circular_progress.dart';
import 'package:letshare/src/pages/main/main_vm.dart';
import 'package:letshare/src/pages/main/widgets/app_bottom_bar.dart';

@RoutePage()
class MainPage extends StatelessWidget with MixinBasePage<MainVM> {
  MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => AutoTabsRouter.pageView(
        physics: const NeverScrollableScrollPhysics(),
        routes: [
          HomeRoute(),
          HomeRoute(),
          HomeRoute(),
          ProfileRoute(),
        ],
        builder: (context, child, pageController) {
          final tabsRouter = context.tabsRouter;

          return Visibility(
            visible: !provider.isLoading,
            replacement: AppCircularProgress(),
            child: Scaffold(
              extendBody: true,
              resizeToAvoidBottomInset: false,
              body: child,
              bottomNavigationBar: AppBottomBar(
                tabIndex: tabsRouter.activeIndex,
                onPressed: tabsRouter.setActiveIndex,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  MainVM create() => MainVM();

  @override
  void initialise(BuildContext context) {}
}
