import 'package:flutter/material.dart';

class SlidingBox extends StatefulWidget {
  const SlidingBox({
    super.key,
    this.controller,
    this.minHeight = 200.0,
    this.maxHeight = 400.0,
    this.decoration,
    this.padding,
    this.body,
    this.draggable = true,
    this.draggableIcon,
    this.collapsed = false,
    this.collapsedBody,
    this.backdrop,
    this.animationCurve = Curves.fastOutSlowIn,
    this.animationDuration = const Duration(milliseconds: 100),
    this.onBoxSlide,
    this.onBoxClose,
    this.onBoxOpen,
  }) : assert(controller != null, "controller must not be null");

  final BoxController? controller;
  final double minHeight;
  final double maxHeight;
  final Decoration? decoration;
  final EdgeInsetsGeometry? padding;
  final Widget? body;
  final bool draggable;
  final Widget? draggableIcon;
  final bool collapsed;
  final Widget? collapsedBody;
  final Widget? backdrop;
  final Curve animationCurve;
  final Duration animationDuration;
  final ValueChanged<double>? onBoxSlide;
  final VoidCallback? onBoxClose;
  final VoidCallback? onBoxOpen;

  @override
  State<SlidingBox> createState() => _SlidingBoxState();
}

class _SlidingBoxState extends State<SlidingBox> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimationReverse;
  final ScrollController _scrollController = ScrollController();
  bool _isBoxOpen = false;
  bool _isBoxAnimating = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      reverseDuration: widget.animationDuration,
      value: 0.0,
    )..addListener(() {
      widget.onBoxSlide?.call(_animationController.value);
      if (_isBoxOpen && _animationController.value == 0.0) {
        widget.onBoxClose?.call();
      }
      if (!_isBoxOpen && _animationController.value == 1.0) {
        widget.onBoxOpen?.call();
      }
    });

    _fadeAnimationReverse = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: widget.animationCurve,
        reverseCurve: widget.animationCurve,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    widget.controller?._addState(this);
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [widget.backdrop ?? SizedBox.shrink(), _body()],
    );
  }

  /// Returns a Widget that placed in [SlidingBox.body].
  Widget _body() {
    return _gestureHandler(
      dragUpdate: widget.draggable,
      dragEnd: widget.draggable,
      onTap: widget.draggable,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: () {
                final height = _animationController.value;
                final maxHeight = widget.maxHeight;
                final minHeight = widget.minHeight;
                final viewInsets = MediaQuery.of(context).viewInsets.bottom;
                final minHeightValue = (maxHeight - viewInsets) - minHeight;
                return (height * minHeightValue) + minHeight;
              }(),
              padding: widget.padding,
              decoration: widget.decoration,
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  widget.draggableIcon ?? SizedBox.shrink(),
                  SizedBox(height: 12.0),
                  Expanded(
                    child: Visibility(
                      visible:
                          _animationController.value > 0.5 || widget.collapsed,
                      replacement: FadeTransition(
                        opacity: _fadeAnimationReverse,
                        child: widget.collapsedBody,
                      ),
                      child: widget.body ?? SizedBox.shrink(),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Returns a gesture detector when user dragging on the box or backdrop.
  Widget _gestureHandler({
    required Widget child,
    bool dragUpdate = false,
    bool dragEnd = false,
    bool onTap = false,
  }) {
    return GestureDetector(
      onVerticalDragUpdate:
          dragUpdate ? (details) => _onGestureUpdate(details.delta.dy) : null,
      onVerticalDragEnd:
          dragEnd ? (details) => _onGestureEnd(details.velocity) : null,
      onTap: onTap ? _onGestureTap : null,
      child: child,
    );
  }

  /// handles when user dragging the sliding box.
  void _onGestureUpdate(double dy) {
    if (_isBoxAnimating) return;
    _animationController.value -=
        dy /
        ((widget.maxHeight - MediaQuery.of(context).viewInsets.bottom) -
            widget.minHeight);
    if (widget.controller == null) return;
    if (_animationController.value == 1.0) {
      widget.controller?.openBox();
    } else if (_animationController.value == 0.0) {
      widget.controller?.closeBox();
    }
  }

  /// handles when user stops sliding.
  void _onGestureEnd(Velocity v) {
    if (_isBoxAnimating == true) return;
    _isBoxAnimating = true;
    if (v.pixelsPerSecond.dy > 0 &&
        v.pixelsPerSecond.dy >
            (widget.maxHeight - MediaQuery.of(context).viewInsets.bottom)) {
      _animationController
          .animateTo(
            0.0,
            duration: widget.animationDuration,
            curve: widget.animationCurve,
          )
          .then((_) => _isBoxAnimating = false)
          .then((_) {
            widget.controller?.closeBox();
          });
    } else if (v.pixelsPerSecond.dy < 0 &&
        v.pixelsPerSecond.dy <
            -(widget.maxHeight - MediaQuery.of(context).viewInsets.bottom)) {
      _animationController
          .animateTo(
            1.0,
            duration: widget.animationDuration,
            curve: widget.animationCurve,
          )
          .then((_) => _isBoxAnimating = false)
          .then((_) {
            widget.controller?.openBox();
          });
    } else {
      if (_animationController.value < 0.7) {
        _animationController
            .animateTo(
              0.0,
              duration: widget.animationDuration,
              curve: widget.animationCurve,
            )
            .then((_) => _isBoxAnimating = false)
            .then((_) {
              widget.controller?.closeBox();
            });
      } else {
        _animationController
            .animateTo(
              1.0,
              duration: widget.animationDuration,
              curve: widget.animationCurve,
            )
            .then((_) => _isBoxAnimating = false)
            .then((_) {
              widget.controller?.openBox();
            });
      }
    }
  }

  /// handles when user tap on sliding box.
  void _onGestureTap() {
    if (_isBoxAnimating == true) return;
    widget.controller != null && widget.controller!.isBoxOpen
        ? widget.controller?.closeBox()
        : widget.controller?.openBox();
  }

  /// Closes the sliding box with animation (i.e. to the SlidingBox.maxHeight).
  Future<void> _closeBox() async {
    return _animationController.fling(velocity: -1.0).then((_) {
      setState(() {
        _isBoxOpen = false;
      });
    });
  }

  /// Opens the sliding box with animation (i.e. to the [SlidingBox.maxHeight]).
  Future<void> _openBox() async {
    return _animationController.fling(velocity: 1.0).then((_) {
      setState(() {
        _isBoxOpen = true;
      });
    });
  }

  /// Hides [SlidingBox.body] (i.e. is invisible).
  Future<void> _hideBox() {
    return _animationController.fling(velocity: -1.0).then((_) {});
  }

  /// Shows [SlidingBox.body] (i.e. is visible).
  Future<void> _showBox() {
    return _animationController.fling(velocity: 1.0).then((x) {});
  }

  /// Sets current box position.
  Future<void> _setPosition(double value) {
    assert(0.0 <= value && value <= 1.0);
    return _animateBoxToPosition(value).then((_) {
      _boxPosition = value;
    });
  }

  /// Animate the box position to value - value must between 0.0 and 1.0.
  Future<void> _animateBoxToPosition(double value) {
    assert(0.0 <= value && value <= 1.0);
    return _animationController.animateTo(
      value,
      duration: widget.animationDuration,
      curve: widget.animationCurve,
    );
  }

  /// Sets current box position.
  set _boxPosition(double value) {
    assert(0.0 <= value && value <= 1.0);
    _animationController.value = value;
  }

  double get _boxPosition => _animationController.value;
  double get _minHeight => widget.minHeight;
  double get _maxHeight => widget.maxHeight;
}

class MenuIconValue {
  const MenuIconValue({this.isOpenMenuIcon = false});

  final bool? isOpenMenuIcon;
  factory MenuIconValue.closeMenu() {
    return const MenuIconValue(isOpenMenuIcon: false);
  }

  factory MenuIconValue.openMenu() {
    return const MenuIconValue(isOpenMenuIcon: true);
  }
}

class BoxController extends ValueNotifier<MenuIconValue> {
  BoxController() : super(const MenuIconValue());

  _SlidingBoxState? _boxState;

  void _addState(_SlidingBoxState boxState) {
    _boxState = boxState;
  }

  /// Determine if the [SlidingBox.controller] is attached to an instance of the
  /// [SlidingBox] (this property must be true before any other [BoxController]
  /// functions can be used).
  bool get isAttached => _boxState != null;

  /// Closes the sliding box with animation.
  /// (i.e. to the [SlidingBox.minHeight]).
  Future<void> closeBox() async {
    try {
      assert(isAttached, "BoxController must be attached to a SlidingBox");
      value = MenuIconValue.openMenu();
      return _boxState?._closeBox().then((_) => notifyListeners());
    } catch (e) {
      return;
    }
  }

  /// Opens the sliding box with animation.
  /// (i.e. to the [SlidingBox.maxHeight]).
  Future<void> openBox() async {
    try {
      assert(isAttached, "BoxController must be attached to a SlidingBox");
      value = MenuIconValue.closeMenu();
      return _boxState?._openBox().then((_) => notifyListeners());
    } catch (e) {
      return;
    }
  }

  /// Hides the sliding box (i.e. is invisible).
  Future<void> hideBox() async {
    try {
      assert(isAttached, "BoxController must be attached to a SlidingBox");
      return _boxState?._hideBox();
    } catch (e) {
      return;
    }
  }

  /// Shows the sliding box (i.e. is visible).
  Future<void> showBox() async {
    try {
      assert(isAttached, "BoxController must be attached to a SlidingBox");
      return _boxState?._showBox();
    } catch (e) {
      return;
    }
  }

  Future<void> setPosition(double value) async {
    try {
      assert(isAttached, "BoxController must be attached to a SlidingBox");
      assert(0.0 <= value && value <= 1.0);
      return _boxState?._setPosition(value);
    } catch (e) {
      return;
    }
  }

  /// Returns current box position (a value between 0.0 and 1.0).
  double get getPosition {
    assert(isAttached, "BoxController must be attached to a SlidingBox");
    return _boxState?._boxPosition ?? 0.0;
  }

  /// Returns whether or not the box is open.
  bool get isBoxOpen {
    assert(isAttached, "BoxController must be attached to a SlidingBox");
    return _boxState?._isBoxOpen ?? false;
  }

  /// Returns whether or not the box is close or collapsed.
  bool get isBoxClosed {
    assert(isAttached, "BoxController must be attached to a SlidingBox");
    return !(_boxState?._isBoxOpen ?? false);
  }

  /// Returns current box [SlidingBox.minHeight].
  double get minHeight {
    assert(isAttached, "BoxController must be attached to a SlidingBox");
    return _boxState?._minHeight ?? 0.0;
  }

  /// Returns current box [SlidingBox.maxHeight].
  double get maxHeight {
    assert(isAttached, "BoxController must be attached to a SlidingBox");
    return _boxState?._maxHeight ?? 0.0;
  }
}
