import 'package:auto_route/auto_route.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/pages/main/discovery/page/create_project/create_project_page.dart';
import 'package:letshare/src/utils/extension.dart';

import 'discovery_vm.dart';

@RoutePage()
class DiscoveryPage extends StatelessWidget with MixinBasePage<DiscoveryVm> {
  DiscoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/bg_discovery.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Header with filter icon
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 16.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 40.0,
                        height: 40.0,
                        decoration: BoxDecoration(
                          color: AppColor.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: Center(
                          child: AppAsset.icons.icFilterApp.svg(
                            width: 24.0,
                            height: 24.0,
                            colorFilter: ColorFilter.mode(
                              AppColor.white,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                // Cards section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      // Create a project card
                      Expanded(
                        child: _buildProjectCard(
                          context,
                          title: 'Create a\nproject',
                          icon: AppAsset.icons.icBowling.svg(
                            width: 32.0,
                            height: 32.0,
                          ),
                          isLeftAligned: true,
                          onTap: () => _showCreateProjectModal(context),
                        ),
                      ),
                      24.sizedWidth,
                      // Discovery project card
                      Expanded(
                        child: _buildProjectCard(
                          context,
                          title: 'Discovery\nproject',
                          icon: AppAsset.icons.icController.svg(
                            width: 32.0,
                            height: 32.0,
                          ),
                          isLeftAligned: false,
                          onTap:
                              () =>
                                  context.router.push(DiscoveryProjectRoute()),
                        ),
                      ),
                    ],
                  ),
                ),
                85.sizedHeight,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProjectCard(
    BuildContext context, {
    required String title,
    required Widget icon,
    required bool isLeftAligned,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipPath(
        clipper: _CardClipper(isLeftAligned: isLeftAligned),
        child: Container(
          height: 195.0,
          padding: const EdgeInsets.only(
            left: 20.0,
            right: 20.0,
            top: 35.0,
            bottom: 20.0,
          ),
          decoration: BoxDecoration(color: AppColor.primaryDefault),
          child: Column(
            crossAxisAlignment:
                isLeftAligned
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.end,
            children: [
              // Icon container
              Container(
                width: 48.0,
                height: 48.0,
                decoration: BoxDecoration(
                  color: AppColor.hB8F29E,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(child: icon),
              ),
              Spacer(),
              // Title
              Text(
                title,
                style: context.appStyle.display24Bold.copyWith(
                  color: AppColor.primaryText,
                  height: 1.2,
                ),
                textAlign: isLeftAligned ? TextAlign.left : TextAlign.right,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCreateProjectModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      useSafeArea: false,
      constraints: const BoxConstraints(minWidth: double.infinity),
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 1,
            minChildSize: 0.5,
            maxChildSize: 1,
            builder: (context, scrollController) => CreateProjectPage(),
          ),
    );
  }

  @override
  DiscoveryVm create() => DiscoveryVm();

  @override
  void initialise(BuildContext context) {
    // Navigation is handled directly in the Page
  }
}

class _CardClipper extends CustomClipper<Path> {
  final bool isLeftAligned;

  _CardClipper({required this.isLeftAligned});

  @override
  Path getClip(Size size) {
    final path = Path();
    const double radius = 30.0;
    const double notchSize = 60.0; // Kích thước của vết lõm

    if (isLeftAligned) {
      // Card bên trái - lõm ở góc trên phải
      path.moveTo(0, radius);
      // Góc trên trái bo tròn
      path.quadraticBezierTo(0, 0, radius, 0);
      // Đường thẳng đến chỗ bắt đầu lõm
      path.lineTo(size.width - notchSize - 20, 0);
      // Tạo góc lõm (concave) - đường cong vào TRONG
      path.quadraticBezierTo(
        size.width - notchSize - 10 / 2, // điểm điều khiển x (gần giữa vết lõm)
        notchSize / 2, // điểm điều khiển y (kéo vào trong)
        size.width, // điểm kết thúc x
        notchSize - 10, // điểm kết thúc y
      );
      // Đường thẳng xuống
      path.lineTo(size.width, size.height - radius);
      // Góc dưới phải bo tròn
      path.quadraticBezierTo(
        size.width,
        size.height,
        size.width - radius,
        size.height,
      );
      // Đường thẳng sang trái
      path.lineTo(radius, size.height);
      // Góc dưới trái bo tròn
      path.quadraticBezierTo(0, size.height, 0, size.height - radius);
      path.close();
    } else {
      // Card bên phải - lõm ở góc trên trái (đối xứng với card trái)
      path.moveTo(0, notchSize - 10);
      // Tạo góc lõm (concave) - đường cong vào TRONG
      path.quadraticBezierTo(
        notchSize + 10 / 2, // điểm điều khiển x (đối xứng)
        notchSize / 2, // điểm điều khiển y (gần giữa vết lõm)
        notchSize + 20, // điểm kết thúc x (đối xứng)
        0, // điểm kết thúc y
      );
      // Đường thẳng sang phải
      path.lineTo(size.width - radius, 0);
      // Góc trên phải bo tròn
      path.quadraticBezierTo(size.width, 0, size.width, radius);
      // Đường thẳng xuống
      path.lineTo(size.width, size.height - radius);
      // Góc dưới phải bo tròn
      path.quadraticBezierTo(
        size.width,
        size.height,
        size.width - radius,
        size.height,
      );
      // Đường thẳng sang trái
      path.lineTo(radius, size.height);
      // Góc dưới trái bo tròn
      path.quadraticBezierTo(0, size.height, 0, size.height - radius);
      path.close();
    }

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
