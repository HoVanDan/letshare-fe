import 'dart:math';
import 'package:flutter/material.dart';
import 'package:letshare/src/pages/main/discovery/page/discovery_project/widgets/project_card.dart';

class SwipeableCards extends StatefulWidget {
  final List<ProjectCardData> cards;
  final Function(int index, SwipeDirection direction)? onSwipe;

  const SwipeableCards({super.key, required this.cards, this.onSwipe});

  @override
  State<SwipeableCards> createState() => _SwipeableCardsState();
}

class _SwipeableCardsState extends State<SwipeableCards>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  Offset _position = Offset.zero;
  double _angle = 0;
  Size _screenSize = Size.zero;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _screenSize = MediaQuery.of(context).size;

    return Stack(
      children:
          List.generate(min(2, widget.cards.length - _currentIndex), (index) {
            final cardIndex = _currentIndex + index;
            if (cardIndex >= widget.cards.length) {
              return const SizedBox.shrink();
            }

            if (index == 0) {
              return _buildFrontCard(widget.cards[cardIndex]);
            } else {
              return _buildBackCard(widget.cards[cardIndex], index);
            }
          }).reversed.toList(),
    );
  }

  Widget _buildFrontCard(ProjectCardData cardData) {
    return Positioned.fill(
      child: GestureDetector(
        onPanStart: _onPanStart,
        onPanUpdate: _onPanUpdate,
        onPanEnd: _onPanEnd,
        child: Transform.translate(
          offset: _position,
          child: Transform.rotate(
            angle: _angle,
            child: ProjectCard(
              imageUrl: cardData.imageUrl,
              title: cardData.title,
              description: cardData.description,
              distance: cardData.distance,
              members: cardData.members,
              matchPercentage: cardData.matchPercentage,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackCard(ProjectCardData cardData, int index) {
    final scale = 1 - (index * 0.05);
    final top = index * 10.0;

    return Positioned.fill(
      top: top,
      child: Transform.scale(
        scale: scale,
        child: ProjectCard(
          imageUrl: cardData.imageUrl,
          title: cardData.title,
          description: cardData.description,
          distance: cardData.distance,
          members: cardData.members,
          matchPercentage: cardData.matchPercentage,
        ),
      ),
    );
  }

  void _onPanStart(DragStartDetails details) {
    // Dragging started
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _position += details.delta;
      _angle = _position.dx / _screenSize.width * 0.5;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_position.dx.abs() > 100) {
      // Swipe completed
      final direction =
          _position.dx > 0 ? SwipeDirection.right : SwipeDirection.left;

      _animateCardOff(direction);
    } else {
      // Return to center
      _resetPosition();
    }
  }

  void _animateCardOff(SwipeDirection direction) {
    final endX =
        direction == SwipeDirection.right
            ? _screenSize.width
            : -_screenSize.width;

    setState(() {
      _position = Offset(endX, _position.dy);
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        widget.onSwipe?.call(_currentIndex, direction);

        setState(() {
          _currentIndex++;
          _position = Offset.zero;
          _angle = 0;
        });
      }
    });
  }

  void _resetPosition() {
    setState(() {
      _position = Offset.zero;
      _angle = 0;
    });
  }
}

class ProjectCardData {
  final String imageUrl;
  final String title;
  final String description;
  final String distance;
  final String members;
  final int matchPercentage;

  ProjectCardData({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.distance,
    required this.members,
    required this.matchPercentage,
  });
}

enum SwipeDirection { left, right }
