import 'package:auto_route/auto_route.dart';
import 'package:letshare/src/components/button/app_circle_button.dart';
import 'package:letshare/src/components/widget/app_bar_widget.dart';
import 'package:letshare/src/components/widget/paged_builder.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/widget/app_refresh_indicator.dart';
import 'package:letshare/src/models/notify_model.dart';
import 'package:letshare/src/pages/main/notification/notification_vm.dart';
import 'package:letshare/src/pages/main/notification/widgets/notification_card.dart';
import 'package:letshare/src/utils/extension.dart';

@RoutePage()
class NotificationPage extends StatelessWidget
    with MixinBasePage<NotificationVM> {
  NotificationPage({super.key, this.onTap});
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        appBar: AppBarWidget(
          headerSize: Size.fromHeight(context.padding.top + 56.0),
          title: S.of(context).titleNotification,
          leading: SizedBox.shrink(),
          actions: [
            AppCircleButton.radius(
              AppAsset.icons.icSetting2,
              onPressed: () {
              },
            ),
          ],
        ),
        body: AppRefreshIndicator(
          onRefresh: provider.onRefresh,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                sliver: PagedSliverList<int, NotifyModel>.separated(
                  state: provider.pagingState,
                  fetchNextPage: provider.getNotifications,
                  separatorBuilder: (_, index) => 16.sizedHeight,
                  builderDelegate: PagedBuilder(
                    onRefresh: provider.onRefresh,
                    itemBuilder: (context, item, index) {
                      return NotificationCard(
                        item: item,
                        showHeader: true,
                        headerText: 'Hello',
                        onTap: () {
                          provider.postMarkAsRead(item.id ?? '');
                        },
                      );
                    },
                  ),
                ),
              ),
              context.sizedBottom(56.0).sliverBox,
            ],
          ),
        ),
      ),
    );
  }

 

  @override
  NotificationVM create() => NotificationVM();

  @override
  void initialise(BuildContext context) {}
}
