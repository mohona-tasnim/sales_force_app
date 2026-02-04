import 'package:flutter/material.dart';

enum SlideDirection {
  leftToRight,
  rightToLeft,
}

/// Controller that manages only one open slidable at a time
class SlidableController {
  static final SlidableController _instance = SlidableController._internal();
  factory SlidableController() => _instance;
  SlidableController._internal();

  int? _openIndex;
  final List<_CustomSlidableState> _registered = [];

  // ignore: library_private_types_in_public_api
  void register(_CustomSlidableState state) {
    _registered.add(state);
  }

  // ignore: library_private_types_in_public_api
  void unregister(_CustomSlidableState state) {
    _registered.remove(state);
  }

  // ignore: library_private_types_in_public_api
  void open(int index, _CustomSlidableState current) {
    if (_openIndex == index) return;
    _openIndex = index;
    for (final item in _registered) {
      if (item != current) {
        item.close();
      }
    }
  }

  void clearOpen() {
    _openIndex = null;
  }
}

/// Slidable action button
class SlidableAction {
  final IconData icon;
  final String? label;
  final Color color;
  final VoidCallback onTap;

  SlidableAction({
    required this.icon,
    required this.color,
    required this.onTap,
    this.label,
  });
}

/// Custom slidable widget
class CustomSlidable extends StatefulWidget {
  final int index;
  final Widget child;
  final List<SlidableAction> actions;
  final SlideDirection slideDirection;
  final double actionWidth;
  final double borderRadius;
  final Duration duration;

  const CustomSlidable({
    Key? key,
    required this.index,
    required this.child,
    required this.actions,
    required this.slideDirection,
    this.actionWidth = 80,
    this.borderRadius = 12,
    this.duration = const Duration(milliseconds: 250),
  }) : super(key: key);

  @override
  State<CustomSlidable> createState() => _CustomSlidableState();
}

class _CustomSlidableState extends State<CustomSlidable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final SlidableController _slidableController;
  late double maxSlideDistance;

  @override
  void initState() {
    super.initState();
    maxSlideDistance = widget.actionWidth * widget.actions.length;
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      lowerBound: 0.0,
      upperBound: 1.0,
    );

    _slidableController = SlidableController();
    _slidableController.register(this);
  }

  void close() => _controller.reverse();

  void _onDragUpdate(DragUpdateDetails details) {
    double delta = details.primaryDelta ?? 0;
    if (widget.slideDirection == SlideDirection.rightToLeft) {
      delta = -delta;
    }
    final progress = _controller.value + delta / maxSlideDistance;
    _controller.value = progress.clamp(0.0, 1.0);
  }

  void _onDragEnd(DragEndDetails details) {
    if (_controller.value > 0.3) {
      _controller.forward();
      _slidableController.open(widget.index, this);
    } else {
      _controller.reverse();
      _slidableController.clearOpen();
    }
  }

  void _handleTap() {
    if (_controller.isCompleted) {
      _controller.reverse();
      _slidableController.clearOpen();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _slidableController.unregister(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragUpdate: _onDragUpdate,
      onHorizontalDragEnd: _onDragEnd,
      onTap: _handleTap,
      behavior: HitTestBehavior.translucent,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final slideAmount = _controller.value * maxSlideDistance;
          final offset = widget.slideDirection == SlideDirection.rightToLeft
              ? -slideAmount
              : slideAmount;

          return ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: Stack(
              children: [
                // Background actions
                Positioned.fill(
                  child: Row(
                    mainAxisAlignment:
                        widget.slideDirection == SlideDirection.rightToLeft
                            ? MainAxisAlignment.end
                            : MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: widget.actions.map((action) {
                      return Container(
                        width: widget.actionWidth,
                        color: action.color,
                        child: InkWell(
                          onTap: () {
                            _controller.reverse();
                            _slidableController.clearOpen();
                            action.onTap();
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(action.icon, color: Colors.white),
                                if (action.label != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4.0),
                                    child: Text(
                                      action.label!,
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 12),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Foreground
                Transform.translate(
                  offset: Offset(offset, 0),
                  child: widget.child,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


/* 
CustomSlidable(
              index: index,
              slideDirection: SlideDirection.leftToRight,
              actions: [
                SlidableAction(
                  icon: Icons.delete,
                  color: Colors.red,
                  label: 'Delete',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Deleted ${items[index]}')),
                    );
                  },
                ),
                SlidableAction(
                  icon: Icons.edit,
                  color: Colors.blue,
                  label: 'Edit',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Edit ${items[index]}')),
                    );
                  },
                ),
              ],
              child: Container(
                height: 60,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                color: Colors.grey.shade200,
                child: Text(items[index]),
              ),
            ), */
            