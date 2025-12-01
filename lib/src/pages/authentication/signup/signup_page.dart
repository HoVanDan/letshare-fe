import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/authentication/signup/signup_vm.dart';

@RoutePage()
class SignupPage extends StatelessWidget with MixinBasePage<SignupVM> {
  SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AppAsset.images.bgSignin.provider(),
              fit: BoxFit.cover,
            ),
          ),
          child: Placeholder(),
        ),
      ),
    );
  }

  @override
  SignupVM create() => SignupVM();

  @override
  void initialise(BuildContext context) {}
}
