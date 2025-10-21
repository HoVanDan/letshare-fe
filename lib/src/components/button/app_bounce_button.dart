import 'dart:math';
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

const _defaultTapDelay = Duration(milliseconds: 150);
const _defaultDuration = Duration(milliseconds: 400);
const _defaultLongPressDuration = Duration(milliseconds: 700);

class AppBounceButton extends StatefulWidget {
  final Function()? onTap;
  final Function(TapUpDetails)? onTapUp;
  final Function(TapUpDetails)? onSecondaryTapUp;
  final Function(TapDownDetails)? onLongPress;
  final Duration duration;
  final Duration tapDelay;
  final Duration longPressDuration;
  final HitTestBehavior behavior;
  final Widget child;
  final bool scale;
  final double scaleFactor;
  final bool tilt;
  final double tiltAngle;
  final FilterQuality? filterQuality;
  final MouseCursor? cursor;

  const AppBounceButton({
    super.key,
    required this.child,
    this.onTap,
    this.onTapUp,
    this.onSecondaryTapUp,
    this.onLongPress,
    this.behavior = HitTestBehavior.deferToChild,
    this.duration = _defaultDuration,
    this.tapDelay = _defaultTapDelay,
    this.longPressDuration = _defaultLongPressDuration,
    this.scale = true,
    this.scaleFactor = 0.95,
    this.tilt = true,
    this.tiltAngle = pi / 10,
    this.filterQuality = FilterQuality.high,
    this.cursor,
  });

  @override
  AppBounceButtonState createState() => AppBounceButtonState();
}

class AppBounceButtonState extends State<AppBounceButton>
    with SingleTickerProviderStateMixin {
  Function()? get onTap => widget.onTap;
  Function(TapUpDetails)? get onTapUp => widget.onTapUp;

  Function(TapDownDetails)? get onLongPress => widget.onLongPress;

  late AnimationController _controller;

  DateTime? _lastTapDownTime;
  DateTime? _lastTapTime;

  Offset? _lastTapLocation;

  Size? lastSize;

  bool isLongPressing = false, isCancelled = false;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      value: 0,
    );
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.deferToChild,
    onTapDown: _onTapDown,
    onPanUpdate: _onPointerMove,
    onTapCancel: _onTapCancel,
    onTapUp: _onPointerUp,
    onSecondaryTapUp: (details) => widget.onSecondaryTapUp?.call(details),
    dragStartBehavior: DragStartBehavior.down,
    child: AnimatedBuilder(
      animation: _controller,
      builder: (ctx, child) {
        final transform = Matrix4.identity()..setEntry(3, 2, 0.002);

        if (widget.scale) {
          transform.scale(lerpDouble(1, widget.scaleFactor, _controller.value));
        }

        if (widget.tilt && _lastTapLocation != null && lastSize != null) {
          double x, y, xAngle, yAngle;

          x = _lastTapLocation!.dx / lastSize!.width;
          y = _lastTapLocation!.dy / lastSize!.height;

          xAngle = (x - 0.5) * (-widget.tiltAngle) * _controller.value;
          yAngle = (y - 0.5) * (widget.tiltAngle) * _controller.value;

          transform.rotateX(yAngle);
          transform.rotateY(xAngle);
        }

        return Transform(
          transformHitTests: true,
          transform: transform,
          origin: Offset(
            (lastSize?.width ?? 0) / 2,
            (lastSize?.height ?? 0) / 2,
          ),
          filterQuality: widget.filterQuality,
          child: child,
        );
      },
      child: WidgetSizeWrapper(
        onSizeChange: (newSize) {
          lastSize = newSize;
        },
        child: MouseRegion(
          cursor: widget.cursor ?? MouseCursor.defer,
          child: widget.child,
        ),
      ),
    ),
  );

  void _onTapDown(TapDownDetails details) {
    isCancelled = false;
    isLongPressing = true;

    /// Start timing
    _lastTapDownTime = DateTime.now();

    _lastTapLocation = details.localPosition;

    /// Fire the animation right away
    _controller.animateTo(1, curve: Curves.easeOutCubic);

    Future.delayed(widget.longPressDuration, () {
      /// If the user is still pressing after the long press duration, trigger the long press callback.
      if (mounted && isLongPressing) {
        _onLongPress(details);
      }
    });
  }

  void _onTapCancel() {
    isCancelled = true;
    isLongPressing = false;
    _animateBack();
  }

  void _onPointerMove(DragUpdateDetails details) {
    isLongPressing = false;
    if (isCancelled) return;
    if (details.delta.dx.abs() > 1 || details.delta.dy.abs() > 1) {
      _onTapCancel();
    }
  }

  void _onPointerUp(TapUpDetails details) {
    _animateBack();
    isLongPressing = false;

    if (isCancelled) {
      isCancelled = false;
      return;
    }

    if (_lastTapTime != null) {
      final msSinceLastTap =
          DateTime.now().difference(_lastTapTime!).inMilliseconds;

      /// Debounce for twice the minimum tap delay
      if (msSinceLastTap < widget.tapDelay.inMilliseconds * 2) return;
    }

    _lastTapTime = DateTime.now();

    if (_lastTapTime != null) {
      final msSinceTapDown =
          DateTime.now()
              .difference(_lastTapDownTime ?? DateTime.now())
              .inMilliseconds;

      if (msSinceTapDown > widget.tapDelay.inMilliseconds) {
        /// If the minimum delay is ellapsed, immediately trigger the action.
        onTap?.call();
        onTapUp?.call(details);
      } else {
        /// Otherwise, wait for the difference between the actually ellapsed time and the minimum delay before
        /// triggering the animation.
        Future.delayed(
          widget.tapDelay - _lastTapTime!.difference(DateTime.now()),
          () {
            onTap?.call();
            onTapUp?.call(details);
          },
        );
      }
    }
  }

  void _onLongPress(TapDownDetails details) {
    if (isCancelled) {
      isCancelled = false;
      return;
    }

    onLongPress?.call(details);
  }

  void _animateBack() {
    Future.delayed(widget.tapDelay).then((_) {
      if (mounted) _controller.animateTo(0, curve: Curves.easeOutCubic);
    });
  }
}

typedef OnWidgetSizeChange = Function(Size newSize);

class WidgetSizeRenderObject extends RenderProxyBox {
  final OnWidgetSizeChange onSizeChange;
  Size? currentSize;

  WidgetSizeRenderObject(this.onSizeChange);

  @override
  void performLayout() {
    super.performLayout();

    try {
      Size? newSize = child?.size;

      if (newSize != null && currentSize != newSize) {
        currentSize = newSize;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          onSizeChange(newSize);
        });
      }
    } catch (e) {
      //
    }
  }
}

class WidgetSizeWrapper extends SingleChildRenderObjectWidget {
  final OnWidgetSizeChange onSizeChange;

  const WidgetSizeWrapper({
    super.key,
    required this.onSizeChange,
    required Widget super.child,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return WidgetSizeRenderObject(onSizeChange);
  }
}
