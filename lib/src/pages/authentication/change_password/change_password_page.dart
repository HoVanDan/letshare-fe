import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:letshare/router/app_router.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/components/input/app_password_field.dart';
import 'package:letshare/src/components/widget/app_bar_widget.dart';
import 'package:letshare/src/components/widget/app_header_sliver.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:letshare/src/utils/validator.dart';

import 'change_password_vm.dart';

@RoutePage()
class ChangePasswordPage extends StatelessWidget
    with MixinBasePage<ChangePasswordVM> {
  ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(
          headerSize: Size.fromHeight(context.padding.top + 56.0),
          title: 'Change Password',
        ),
        body: CustomScrollView(
          slivers: [
            AppHeaderSliver(
              expandedHeight: context.height,
              toolbarHeight: context.height,
              backgroundColor: Colors.transparent,
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.pin,
                background: Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: context.height - 80.0),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(24.0),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColor.h063AD5, AppColor.h6139DE],
                        ),
                      ),
                    ),
                    IntrinsicHeight(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16.0),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                        ).copyWith(top: context.padding.top + 56.0),
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        alignment: Alignment.topCenter,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppPasswordField(
                              keyField: provider.fieldOldPassword,
                              title: 'Current Password',
                              hintText: 'Enter your password',
                              textInputAction: TextInputAction.next,
                              onChanged: (_) => provider.onChangeValidate(),
                              validator: Validator.password.call,
                            ),
                            16.sizedHeight,
                            AppPasswordField(
                              keyField: provider.fieldNewPassword,
                              title: 'New Password',
                              hintText: 'Enter your new password',
                              textInputAction: TextInputAction.next,
                              onChanged: (_) => provider.onChangeValidate(),
                              validator:
                                  (value) => Validator.newPassword(
                                    value ?? '',
                                    provider
                                        .fieldOldPassword
                                        .currentState
                                        ?.value,
                                  ),
                            ),
                            16.sizedHeight,
                            AppPasswordField(
                              keyField: provider.fieldConfirmPassword,
                              title: 'New Password',
                              hintText: 'Enter your new password',
                              textInputAction: TextInputAction.done,
                              onChanged: (_) => provider.onChangeValidate(),
                              validator:
                                  (value) => Validator.confirmPassword(
                                    value ?? '',
                                    provider
                                        .fieldNewPassword
                                        .currentState
                                        ?.value,
                                  ),
                            ),
                            24.sizedHeight,
                            AppMonoButton(
                              text: 'Change',
                              isLoading: provider.isLoading,
                              onPressed:
                                  provider.isValidated ? provider.submit : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  ChangePasswordVM create() => ChangePasswordVM();

  @override
  void initialise(BuildContext context) {
    provider.onSuccess = (email) {
      context.router.pushAndPopUntil(
        SigninRoute(email: email),
        predicate: (_) => false,
      );
    };
  }
}
