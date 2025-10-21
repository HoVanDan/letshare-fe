import 'package:auto_route/auto_route.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'splash_vm.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with MixinBasePage<SplashVM>, SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> opacity;
  late Animation<double> scale;

  @override
  void initState() {
    super.initState();
    animationController =
        AnimationController(
            duration: const Duration(milliseconds: 3000),
            vsync: this,
          )
          ..forward()
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              if (provider.prefs.isLogin) {
                context.router.replace(MainRoute());
              } else {
                context.router.replace(SigninRoute());
              }
            }
          });
    opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );
    scale = Tween<double>(begin: 1.0, end: 1.4).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        body: AnimatedBuilder(
          animation: animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: scale.value,
              child: Center(
                child: AppAsset.icons.iconFR.image(
                  opacity: opacity,
                  height: 150.0,
                  fit: BoxFit.contain,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  SplashVM create() => SplashVM();

  @override
  void initialise(BuildContext context) async {}
}
