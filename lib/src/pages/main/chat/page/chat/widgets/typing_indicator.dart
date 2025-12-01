import 'package:flutter/material.dart';
import 'package:letshare/src/resources/app_color.dart';
import 'package:letshare/src/resources/app_style_scheme.dart';
import 'package:letshare/src/utils/extension.dart';

class TypingIndicator extends StatefulWidget {
  final String? userName;
  final String? avatarUrl;

  const TypingIndicator({super.key, this.userName, this.avatarUrl});

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAvatar(),
          8.sizedWidth,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.userName != null) ...[
                Text(
                  widget.userName!,
                  style: context.appStyle.display12Bold.copyWith(
                    color: AppColor.black,
                  ),
                ),
                4.sizedHeight,
              ],
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                decoration: BoxDecoration(
                  color: AppColor.hF9F9F9,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4.0),
                    topRight: Radius.circular(16.0),
                    bottomLeft: Radius.circular(16.0),
                    bottomRight: Radius.circular(16.0),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildDot(0),
                    4.sizedWidth,
                    _buildDot(1),
                    4.sizedWidth,
                    _buildDot(2),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColor.coolgray10,
        image:
            widget.avatarUrl != null
                ? DecorationImage(
                  image: AssetImage(widget.avatarUrl!),
                  fit: BoxFit.cover,
                )
                : null,
      ),
      child:
          widget.avatarUrl == null
              ? Icon(Icons.person, size: 18, color: AppColor.coolgray40)
              : null,
    );
  }

  Widget _buildDot(int index) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final delay = index * 0.2;
        final value = (_controller.value - delay) % 1.0;
        final opacity = value < 0.5 ? value * 2 : (1 - value) * 2;

        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColor.coolgray40.withValues(alpha: 0.3 + opacity * 0.7),
          ),
        );
      },
    );
  }
}
