import 'package:flutter/material.dart';

class AppHeaderSliver extends StatefulWidget {
  final ScrollController? scrollController;
  final Widget? title;
  final Widget? flexibleSpace;
  final PreferredSizeWidget? bottom;
  final Widget? leading;
  final bool pinned;
  final bool stretch;
  final double expandedHeight;
  final double toolbarHeight;
  final double? collapsedHeight;
  final bool darkBrightness;
  final Color? backgroundColor;
  final List<Widget>? actions;

  const AppHeaderSliver({
    super.key,
    this.scrollController,
    this.title,
    this.flexibleSpace,
    this.bottom,
    this.leading,
    this.pinned = true,
    this.stretch = false,
    this.expandedHeight = 450.0,
    this.toolbarHeight = 56.0,
    this.collapsedHeight,
    this.darkBrightness = false,
    this.backgroundColor,
    this.actions,
  });

  @override
  AppHeaderSliverState createState() => AppHeaderSliverState();
}

class AppHeaderSliverState extends State<AppHeaderSliver>
    with SingleTickerProviderStateMixin {
  late AnimationController animController;
  late Animation<double> separatorOpacityAnim;
  bool previousMinifiedState = false;

  @override
  void initState() {
    super.initState();
    animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    separatorOpacityAnim = CurvedAnimation(
      parent: animController,
      curve: const Interval(0.0, 1.0, curve: Curves.easeIn),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    widget.scrollController?.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.scrollController?.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    if (!previousMinifiedState && minified) {
      previousMinifiedState = true;
      animController.forward();
    }
    if (previousMinifiedState && !minified) {
      previousMinifiedState = false;
      animController.reverse();
    }
  }

  double get scrollOffset => offset;

  bool get expanded => offset == 0;

  bool get minified {
    return offset > (widget.expandedHeight - widget.toolbarHeight);
  }

  double get offset {
    try {
      return widget.scrollController?.offset ?? 0;
    } catch (_) {
      return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: separatorOpacityAnim,
      builder:
          (context, child) => SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: widget.pinned,
            forceElevated: false,
            stretch: widget.stretch,
            toolbarHeight: widget.toolbarHeight,
            expandedHeight: widget.expandedHeight,
            collapsedHeight: widget.collapsedHeight,
            elevation: animController.value,
            backgroundColor: widget.backgroundColor,
            foregroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            title: widget.title,
            titleSpacing: 1.0,
            flexibleSpace: child,
            bottom: widget.bottom,
            actions: widget.actions,
            leading: widget.leading,
          ),
      child: widget.flexibleSpace,
    );
  }
}
