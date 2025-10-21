import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/button/app_circle_button.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/components/input/app_text_field.dart';
import 'package:letshare/src/components/widget/app_bar_widget.dart';
import 'package:letshare/src/components/widget/dotted_line.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:letshare/src/utils/validator.dart';

import 'forgot_password_01_vm.dart';

@RoutePage()
class ForgotPassword01Page extends StatelessWidget
    with MixinBasePage<ForgotPassword01VM> {
  ForgotPassword01Page({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBarWidget(
          headerSize: Size.fromHeight(context.padding.top + 56.0),
          title: 'Forgot Password',
          titleColor: AppColor.primaryText,
          leading: AppCircleButton(
            AppAsset.icons.icArrowLeft,
            color: AppColor.hF2F2F2,
            iconColor: AppColor.secondaryText,
            onPressed: context.maybePop,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: CustomScrollView(
            slivers: [
              SliverList.list(
                children: [
                  20.sizedHeight,
                  Text(
                    'Password Recovery',
                    style: context.appStyle.display20Bold.copyWith(
                    ),
                    textAlign: TextAlign.center,
                  ),
                  4.sizedHeight,
                  Text(
                    'Enter your email to reset your password.',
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
                    hintText: 'Enter your email',
                    keyboardType: TextInputType.emailAddress,
                    onChanged: provider.onChangeValidate,
                    validator: Validator.email.call,
                    textInputAction: TextInputAction.done,
                  ),
                  32.sizedHeight,
                ],
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AppMonoButton(
                      text: 'Continue',
                      isLoading: provider.isSaved,
                      onPressed:
                          provider.isValidated
                              ? () => provider.submitForgot()
                              : null,
                    ),
                    context.sizedBottom(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  ForgotPassword01VM create() => ForgotPassword01VM();

  @override
  void initialise(BuildContext context) {}
}
