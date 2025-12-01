import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';

class AppDialog extends StatefulWidget {
  final Widget? content;
  final Widget? overlayContent;
  final Color backgroundColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final List<BoxShadow>? boxShadow;
  final Border? border;
  final bool canPop;
  final Widget? illustration;

  const AppDialog({
    super.key,
    this.content,
    this.overlayContent,
    required this.backgroundColor,
    required this.padding,
    required this.margin,
    this.boxShadow,
    this.border,
    this.canPop = true,
    this.illustration,
  });

  @override
  State<AppDialog> createState() => _AppDialogState();
}

class _AppDialogState extends State<AppDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );

  late final Animation<double> _scaleAnimation = CurvedAnimation(
    parent: _controller,
    curve: Curves.decelerate,
  ).drive(Tween(begin: 0.25, end: 1.0));

  late final Animation<double> _opacityAnimation = CurvedAnimation(
    parent: _controller,
    curve: Curves.decelerate,
  ).drive(Tween(begin: 0.25, end: 1.0));

  @override
  void initState() {
    super.initState();
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dialogContent =
        widget.overlayContent ??
        Container(
          padding: widget.padding,
          margin: widget.margin,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(24.0),
            boxShadow: widget.boxShadow,
            border: widget.border,
          ),
          child: widget.content,
        );

    return PopScope(
      canPop: widget.canPop,
      child: Material(
        color: Colors.transparent,
        child: GestureDetector(
          onTap: FocusScope.of(context).unfocus,
          behavior: HitTestBehavior.translucent,
          child: FadeTransition(
            opacity: _opacityAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Center(
                child: IntrinsicHeight(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      widget.illustration ?? const SizedBox.shrink(),
                      dialogContent,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<T?> appShowDialog<T>(
  BuildContext context, {
  bool barrierDismissible = true,
  Color backgroundColor = AppColor.white,
  Color? barrierColor,
  EdgeInsetsGeometry padding = const EdgeInsets.symmetric(
    horizontal: 20.0,
    vertical: 24.0,
  ),
  EdgeInsetsGeometry margin = const EdgeInsets.symmetric(horizontal: 10.0),
  List<BoxShadow>? boxShadow,
  Border? border,
  bool canPop = true,
  Widget? overlayContent,
  Widget? content,
  Widget? illustration,
}) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: barrierColor ?? AppColor.h999999.withValues(alpha: 0.32),
    transitionDuration: const Duration(milliseconds: 450),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    },
    pageBuilder: (context, animation, secondaryAnimation) {
      return AppDialog(
        backgroundColor: backgroundColor,
        padding: padding,
        margin: margin,
        boxShadow: boxShadow,
        border: border,
        canPop: canPop,
        overlayContent: overlayContent,
        content: content,
        illustration: illustration,
      );
    },
  );
}
