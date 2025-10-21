import 'package:auto_route/auto_route.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/widget/app_header_sliver.dart';
import 'package:letshare/src/utils/extension.dart';

import 'home_vm.dart';

@RoutePage()
class HomePage extends StatelessWidget with MixinBasePage<HomeVM> {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        backgroundColor: AppColor.white,
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColor.h063AD5, AppColor.h6139DE],
              stops: const [0.0, 0.3],
            ),
          ),
          child: CustomScrollView(
            slivers: [
              AppHeaderSliver(
                expandedHeight: 160.0,
                toolbarHeight: 64.0,
                backgroundColor: Colors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.pin,
                  background: SafeArea(child: Placeholder()),
                ),
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Container(
                  padding: EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24.0),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColor.black.withValues(alpha: 0.05),
                        blurRadius: 10.0,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Category',
                        style: context.appStyle.display14Regular.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      12.sizedHeight,
                      context.sizedBottom(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  HomeVM create() => HomeVM();

  @override
  void initialise(BuildContext context) {}
}
