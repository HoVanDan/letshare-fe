import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:letshare/src/base/base_page.dart';
import 'package:letshare/src/components/button/app_circle_button.dart';
import 'package:letshare/src/components/button/app_mono_button.dart';
import 'package:letshare/src/components/widget/app_bar_widget.dart';
import 'package:letshare/src/components/widget/dotted_line.dart';
import 'package:letshare/src/constants/app_constants.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import 'otp_vm.dart';

@RoutePage()
class OtpPage extends StatelessWidget with MixinBasePage<OtpVM> {
  OtpPage({super.key, required this.email});
  final String email;

  @override
  Widget build(BuildContext context) {
    return builder(
      () => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBarWidget(
          headerSize: Size.fromHeight(context.padding.top + 56.0),
          title: 'Verify Email',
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
                    'OTP Verification',
                    style: context.appStyle.display20Bold.copyWith(
                    ),
                    textAlign: TextAlign.center,
                  ),
                  4.sizedHeight,
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'Enter the',
                      style: context.appStyle.display14Regular.copyWith(
                        color: AppColor.secondaryText,
                      ),
                      children: [
                        TextSpan(
                          text: ' OTP code ',
                          style: context.appStyle.display16Bold.copyWith(
                            color: AppColor.secondaryText,
                          ),
                        ),
                        TextSpan(
                          text: 'we just sent.',
                          style: context.appStyle.display14Regular.copyWith(
                            color: AppColor.secondaryText,
                          ),
                        ),

                        TextSpan(text: '\n'),
                        TextSpan(
                          text: 'Please check your Email',
                          style: context.appStyle.display14Regular.copyWith(
                            color: AppColor.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  16.sizedHeight,
                  DottedLine(),
                  16.sizedHeight,
                  PinCodeTextField(
                    appContext: context,
                    controller: provider.verifyCodeController,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    length: AppConstants.lengthOtp,
                    blinkWhenObscuring: true,
                    animationType: AnimationType.fade,
                    textStyle: context.appStyle.display24Bold,
                    showCursor: true,
                    cursorColor: AppColor.black,
                    hintCharacter: '-',
                    hintStyle: context.appStyle.display24Regular.copyWith(
                      color: AppColor.secondaryText,
                    ),
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(12.0),
                      fieldHeight: 70.0,
                      fieldWidth: 70.0,
                      borderWidth: 1.0,
                      errorBorderWidth: 1.0,
                      activeBorderWidth: 1.0,
                      selectedBorderWidth: 1.0,
                      inactiveBorderWidth: 1.0,
                      inactiveColor: AppColor.border,
                      inactiveFillColor: AppColor.white,
                      activeColor: AppColor.primary40,
                      activeFillColor: AppColor.hE8EBFC,
                      selectedColor: AppColor.primary40,
                      selectedFillColor: AppColor.hE8EBFC,
                      errorBorderColor: AppColor.error,
                    ),
                    enableActiveFill: true,
                    animationDuration: const Duration(milliseconds: 300),
                    keyboardType: TextInputType.number,
                    onChanged: provider.onChangeValidate,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: context.appStyle.display14Bold.copyWith(
                        color: AppColor.secondaryText,
                      ),
                      children: [
                        TextSpan(text: 'Didn’t get OTP?'),
                        TextSpan(text: ' '),
                        TextSpan(
                          text: () {
                            final duration = provider.expireDuration;
                            final minutes = duration.inMinutes.remainder(60);
                            final seconds = duration.inSeconds.remainder(60);
                            final totalSeconds = minutes * 60 + seconds;
                            if (totalSeconds <= 0) {
                              return 'Resend OTP';
                            } else {
                              return 'Resend in $totalSeconds s';
                            }
                          }(),
                          style: context.appStyle.display14Bold.copyWith(
                            color: AppColor.h1717CA,
                          ),
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = provider.resendCode,
                        ),
                      ],
                    ),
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
                              ? provider.verifyCodeAndGetUser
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
  OtpVM create() => OtpVM(email: email);

  @override
  void initialise(BuildContext context) {}
}
