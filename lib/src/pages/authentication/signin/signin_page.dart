import 'package:auto_route/auto_route.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/components/input/app_password_field.dart';
import 'package:letshare/src/components/input/app_text_field.dart';
import 'package:letshare/src/components/widget/dotted_line.dart';
import 'package:letshare/src/pages/authentication/widget/rich_text_bottom.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/pages/authentication/signin/signin_vm.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:letshare/src/utils/validator.dart';

@RoutePage()
class SigninPage extends StatelessWidget with MixinBasePage<SigninVM> {
  SigninPage({super.key, this.email});
  final String? email;

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        body: CustomScrollView(
          cacheExtent: context.height,
          slivers: [
            SliverList.list(
              children: [
                context.sizedTop(80.0),
                AppAsset.icons.icApple.svg(
                  height: 96.0,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                ),
                12.sizedHeight,
              ],
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 28.0,
                      ),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ).copyWith(bottom: context.padding.bottom + 24.0),
                      decoration: BoxDecoration(
                        color: AppColor.white,
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Welcome back!\nSign in to your account.',
                            style: context.appStyle.display24Bold.copyWith(),
                            textAlign: TextAlign.center,
                          ),
                          4.sizedHeight,
                          Text(
                            'Your planet-positive actions are waiting',
                            style: context.appStyle.display14Regular.copyWith(
                              color: AppColor.secondaryText,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          16.sizedHeight,
                          DottedLine(),
                          16.sizedHeight,
                          AppTextField(
                            keyField: provider.fieldEmail,
                            title: 'Email',
                            hintText: 'Enter your email',
                            keyboardType: TextInputType.emailAddress,
                            onChanged: provider.onChangeValidate,
                            validator: Validator.email.call,
                            textInputAction: TextInputAction.next,
                          ),
                          16.sizedHeight,
                          AppPasswordField(
                            keyField: provider.fieldPassword,
                            title: 'Password',
                            hintText: 'Enter your password',
                            onChanged: provider.onChangeValidate,
                            validator: Validator.password.call,
                            textInputAction: TextInputAction.done,
                          ),
                          4.sizedHeight,
                          GestureDetector(
                            onTap: () {
                              context.pushRoute(ForgotPassword01Route());
                            },
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                'Forgot password',
                                style: context.appStyle.display14Bold.copyWith(
                                  color: AppColor.hB8F29E,
                                ),
                              ),
                            ),
                          ),
                          30.sizedHeight,
                          AppMonoButton(
                            text: 'Sign In',
                            isLoading: provider.isSaved,
                            onPressed:
                                provider.isValidated
                                    ? provider.submitSignin
                                    : null,
                          ),
                          16.sizedHeight,
                          Align(
                            child: RichTextBottom(
                              textNoLink: 'Already have an account?',
                              text: 'Sign up',
                              onTap: () {
                                context.pushRoute(SignupRoute());
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  SigninVM create() => SigninVM(email: email);

  @override
  void initialise(BuildContext context) {}
}
