import 'package:flutter/material.dart';
import 'package:letshare/src/utils/extension.dart';

typedef AppModalBuilder =
    Widget Function(BuildContext context, ScrollController controller);

class ModalWidget extends StatelessWidget {
  const ModalWidget({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.isDismissible = true,
    this.decoration,
    this.barrierColor,
    this.isDraggable = true,
  });
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final bool isDismissible;
  final Decoration? decoration;
  final Color? barrierColor;
  final bool isDraggable;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      margin: margin,
      width: double.infinity,
      decoration:
          decoration ??
          BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.0),
              topRight: Radius.circular(24.0),
            ),
          ),
      child: child,
    );
  }
}

Future<T?> appModal<T>(
  BuildContext context, {
  required AppModalBuilder builder,
  double maxChildSize = 0.8,
  double initialChildSize = 0.3,
  double minChildSize = 0.2,
  bool isDismissible = true,
  EdgeInsets padding = const EdgeInsets.all(16.0),
  EdgeInsets? margin,
  Decoration? decoration,
  Color? barrierColor,
  bool isDraggable = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  isDismissible: isDismissible,
  backgroundColor: Colors.transparent,
  barrierColor: barrierColor ?? Colors.black.withValues(alpha: 0.7),
  constraints: BoxConstraints(maxHeight: context.height * maxChildSize),
  builder: (context) {
    return Visibility(
      visible: isDraggable,
      replacement: ModalWidget(
        padding: padding,
        margin: margin,
        isDismissible: isDismissible,
        decoration: decoration,
        barrierColor: barrierColor,
        child: builder(context, ScrollController()),
      ),
      child: DraggableScrollableSheet(
        maxChildSize: maxChildSize,
        initialChildSize: initialChildSize,
        minChildSize: minChildSize,
        builder: (context, scrollController) {
          return ModalWidget(
            padding: padding,
            isDismissible: isDismissible,
            decoration: decoration,
            barrierColor: barrierColor,
            child: builder(context, scrollController),
          );
        },
      ),
    );
  },
);
