import 'package:flutter/material.dart';
import 'package:letshare/src/components/modal/app_modal.dart';
import 'package:letshare/src/models/language_model.dart';
import 'package:letshare/src/components/button/app_bounce_button.dart';
import 'package:letshare/src/gen/assets.gen.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class ModalLanguage extends StatelessWidget {
  const ModalLanguage({super.key, required this.languages, this.onTap});
  final List<LanguageModel> languages;
  final void Function(LanguageModel code)? onTap;

  static Future<dynamic> show(
    BuildContext context, {
    required List<LanguageModel> languages,
    void Function(LanguageModel code)? onTap,
  }) => appModal(
    context,
    isDraggable: false,
    padding: EdgeInsets.symmetric(
      horizontal: 16.0,
    ).copyWith(top: 8.0, bottom: 24.0),
    decoration: BoxDecoration(
      color: AppColor.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16.0),
        topRight: Radius.circular(16.0),
      ),
      boxShadow: [
        BoxShadow(
          color: AppColor.black.withValues(alpha: 0.1),
          offset: Offset(0.0, -10.0),
          blurRadius: 40.0,
        ),
      ],
    ),
    builder: (context, scrollController) {
      return ModalLanguage(languages: languages, onTap: onTap);
    },
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        10.sizedHeight,
        Container(
          height: 5.0,
          width: 42.0,
          decoration: BoxDecoration(
            color: AppColor.coolgray30,
            borderRadius: BorderRadius.circular(50.0),
          ),
        ),
        16.sizedHeight,
        Center(
          child: Text('Choose Language', style: context.appStyle.display20Bold),
        ),
        16.sizedHeight,
        Divider(height: 1.0, color: AppColor.black.withValues(alpha: 0.1)),
        8.sizedHeight,
        ...languages.map(
          (e) => _LanguageCard(
            value: e.code,
            isSelected: e.isCurrent,
            flag: e.flag ?? '',
            name: e.name ?? '',
            onChanged: (_) {
              onTap?.call(e);
            },
          ),
        ),
        context.sizedBottom(12.0),
      ],
    );
  }
}

class _LanguageCard extends StatelessWidget {
  final String value;
  final String flag;
  final String name;
  final bool isSelected;
  final ValueChanged<String>? onChanged;

  const _LanguageCard({
    required this.value,
    required this.flag,
    required this.name,
    this.isSelected = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppBounceButton(
      onTap: () => onChanged?.call(value),
      child: Container(
        height: 52.0,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          children: [
            Image.asset(flag, height: 24.0, fit: BoxFit.contain),
            10.sizedWidth,
            Expanded(child: Text(name, style: AppStyle.display16Regular)),
            if (isSelected)
              AppAsset.icons.icTickCircle.svg(
                colorFilter: AppColor.black.colorFilter,
                width: 24.0,
                height: 24.0,
              ),
          ],
        ),
      ),
    );
  }
}
