import 'package:auto_route/auto_route.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:video_player/video_player.dart';
import 'splash_vm.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with MixinBasePage<SplashVM> {
  late VideoPlayerController _videoController;

  @override
  void initState() {
    super.initState();
    // Khởi tạo video controller với file .mp4 từ assets
    _videoController =
        VideoPlayerController.asset('assets/videos/splash_load.mp4')
          ..initialize().then((_) {
            setState(() {});
            _videoController.play();
          })
          ..addListener(() {
            if (_videoController.value.position >= const Duration(seconds: 5)) {
              if (provider.prefs.isLogin) {
                context.router.replace(MainRoute());
              } else {
                context.router.replace(SigninRoute());
              }
            }
          });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Center(
              child:
                  _videoController.value.isInitialized
                      ? AspectRatio(
                        aspectRatio: _videoController.value.aspectRatio,
                        child: VideoPlayer(_videoController),
                      )
                      : Container(),
            ),
            // Background image
            Image.asset('assets/images/splash_image.png', fit: BoxFit.cover),

            // Video player ở giữa màn hình
          ],
        ),
      ),
    );
  }

  @override
  SplashVM create() => SplashVM();

  @override
  void initialise(BuildContext context) async {}
}
