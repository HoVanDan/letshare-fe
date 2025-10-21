import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/pages/main/profile/profile_vm.dart';

@RoutePage()
class ProfilePage extends StatelessWidget with MixinBasePage<ProfileVm> {
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(() => Scaffold(body: CustomScrollView(slivers: [
          ],
        )));
  }

  @override
  ProfileVm create() => ProfileVm();

  @override
  void initialise(BuildContext context) {}
}
