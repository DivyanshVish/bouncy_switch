import 'package:flutter/material.dart';

/// A bouncy animated toggle switch.
///
/// The widget is fully controlled using [value] and [onChanged].
///
/// Example:
/// ```dart
/// BouncySwitch(
///   value: isEnabled,
///   onChanged: (v) => setState(() => isEnabled = v),
/// )
/// ```
class BouncySwitch extends StatefulWidget {
  /// Current value of the switch
  final bool value;

  /// Callback when switch changes
  final ValueChanged<bool> onChanged;

  /// Animation duration
  final Duration duration;

  /// Active background color
  final Color activeColor;

  /// Inactive background color
  final Color inactiveColor;

  /// Width of the switch
  final double width;

  /// Height of the switch
  final double height;

  /// Box shadow of the switch
  final List<BoxShadow>? boxShadow;

  /// Dot Color
  final Color? dotColor;

   const BouncySwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.duration = const Duration(milliseconds: 370),
    this.activeColor = Colors.purpleAccent,
    this.inactiveColor = Colors.grey,
    this.width = 110,
    this.height = 50,
    this.boxShadow,
    this.dotColor = Colors.white,
  });

  @override
  State<BouncySwitch> createState() => _BouncySwitchState();
}

class _BouncySwitchState extends State<BouncySwitch>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Alignment> _alignment;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
      value: widget.value ? 1 : 0,
    );

    _alignment = AlignmentTween(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.bounceOut,
        reverseCurve: Curves.bounceIn,
      ),
    );
  }

  @override
  void didUpdateWidget(covariant BouncySwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    widget.value ? _controller.forward() : _controller.reverse();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    widget.onChanged(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.value ? widget.activeColor : widget.inactiveColor;
    final thumbSize = widget.height - 12; // Account for padding

    return GestureDetector(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          return Container(
            width: widget.width,
            height: widget.height,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(widget.height / 2),
              boxShadow: widget.boxShadow,
            ),
            child: Align(
              alignment: _alignment.value,
              child: Container(
                width: thumbSize,
                height: thumbSize,
                decoration: BoxDecoration(
                  color: widget.dotColor,
                  shape: BoxShape.circle, // Changed from rectangle to circle
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}