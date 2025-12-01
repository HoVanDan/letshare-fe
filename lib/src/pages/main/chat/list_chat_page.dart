import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/pages/main/chat/widgets/card_chat.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

import 'list_chat_vm.dart';

@RoutePage()
class ListChatPage extends StatefulWidget {
  const ListChatPage({super.key});

  @override
  State<ListChatPage> createState() => _ListChatPageState();
}

class _ListChatPageState extends State<ListChatPage>
    with MixinBasePage<ListChatVm>, SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/background_chat.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    _buildChatGrid(context),
                    SliverToBoxAdapter(child: context.sizedBottom()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.sizedHeight,
              _buildHeaderTitle(context),
              16.sizedHeight,
              _buildTabBar(context),
              12.sizedHeight,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Chats',
          style: context.appStyle.display24Regular.copyWith(
            fontFamily: 'Satoshi',
            color: AppColor.black,
          ),
        ),
        IconButton(
          onPressed: provider.onSearchPressed,
          icon: AppAsset.icons.icSearch.svg(
            width: 24.0,
            height: 24.0,
            colorFilter: ColorFilter.mode(AppColor.black, BlendMode.srcIn),
          ),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  Widget _buildTabBar(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: AppColor.coolgray10,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: provider.tabController,
        indicator: BoxDecoration(
          color: AppColor.black,
          borderRadius: BorderRadius.circular(15),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: AppColor.white,
        unselectedLabelColor: AppColor.coolgray40,
        labelStyle: context.appStyle.display14Bold,
        unselectedLabelStyle: context.appStyle.display14Regular,
        tabs: const [Tab(text: 'Chat joined'), Tab(text: 'My projects')],
      ),
    );
  }

  Widget _buildChatGrid(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final chatData = provider.currentChatList[index];
          return GestureDetector(
            onTap: () {
              final chatData = provider.currentChatList[index];
              context.router.push(
                ChatRoute(
                  chatId: chatData.id,
                  chatTitle: chatData.title,
                  chatAvatar:
                      chatData.avatars.isNotEmpty ? chatData.avatars[0] : null,
                ),
              );
            },
            child: CardChat(
              imageUrl: chatData.imageUrl,
              distance: chatData.distance,
              title: chatData.title,
              avatars: chatData.avatars,
            ),
          );
        }, childCount: provider.currentChatList.length),
      ),
    );
  }

  @override
  ListChatVm create() => ListChatVm();

  @override
  void initialise(BuildContext context) {
    provider.initTabController(this);
  }
}
