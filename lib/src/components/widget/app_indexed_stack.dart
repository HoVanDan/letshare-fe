import 'package:flutter/widgets.dart';

class AppIndexedStack extends StatefulWidget {
  late final Widget unloadWidget;
  final List<int> preloadIndexes;
  final AlignmentGeometry alignment;
  final StackFit sizing;
  final TextDirection? textDirection;
  final int index;
  final double animationBegin;
  final List<Widget> children;

  AppIndexedStack({
    super.key,
    Widget? unloadWidget,
    this.preloadIndexes = const [],
    this.alignment = AlignmentDirectional.topStart,
    this.sizing = StackFit.loose,
    this.textDirection,
    this.index = 0,
    this.animationBegin = 0.98,
    required this.children,
  }) {
    assert(index >= 0 && index < children.length);
    this.unloadWidget = unloadWidget ?? Container();
  }

  @override
  AppIndexedStackState createState() => AppIndexedStackState();
}

class AppIndexedStackState extends State<AppIndexedStack>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  late Animation<double> _scaleAnimationIn;
  late Animation<double> _scaleAnimationOut;
  late Animation<double> _opacityAnimation;

  bool _isForword = true;

  List<Widget> _children = [];
  final _stackKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    _children = _initialChildren();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _scaleAnimationIn = _getAnimationIn();
    _scaleAnimationOut = _getAnimationOut();
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      _animationController,
    );
    _animationController.forward();
  }

  @override
  void didUpdateWidget(final AppIndexedStack oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.children.length != oldWidget.children.length) {
      _children = _initialChildren();
    }

    _children[widget.index] = widget.children[widget.index];

    if (widget.index != oldWidget.index) {
      _isForword = widget.index > oldWidget.index;
      _animationController.forward(from: 0.0);
    }
  }

  Animation<double> _getAnimationIn() {
    return Tween(begin: widget.animationBegin, end: 1.0)
        .animate(_animationController);
  }

  Animation<double> _getAnimationOut() {
    return Tween(begin: widget.animationBegin, end: 1.0)
        .animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _opacityAnimation,
          child: ScaleTransition(
            scale: _isForword ? _scaleAnimationIn : _scaleAnimationOut,
            child: child,
          ),
        );
      },
      child: IndexedStack(
        key: _stackKey,
        index: widget.index,
        alignment: widget.alignment,
        textDirection: widget.textDirection,
        sizing: widget.sizing,
        children: _children,
      ),
    );
  }

  List<Widget> _initialChildren() {
    return widget.children.asMap().entries.map((entry) {
      final index = entry.key;
      final childWidget = entry.value;

      if (index == widget.index || widget.preloadIndexes.contains(index)) {
        return childWidget;
      } else {
        return widget.unloadWidget;
      }
    }).toList();
  }
}
