import 'package:flutter/material.dart';

class AnimatedCard extends StatefulWidget {
  final Widget Function(BuildContext context, bool isHovering) builder;
  final VoidCallback onTap;
  final BoxDecoration? decoration;
  final double? height;

  const AnimatedCard({
    super.key,
    required this.builder,
    required this.onTap,
    this.decoration,
    this.height,
  });

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isHovering = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovering = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovering = false);
        _controller.reverse();
      },
      child: GestureDetector(
        onTapDown: (_) {
          setState(() => _isHovering = true);
          _controller.forward();
        },
        onTapUp: (_) {
           setState(() => _isHovering = false);
           _controller.reverse();
        },
        onTapCancel: () {
          setState(() => _isHovering = false);
          _controller.reverse();
        },
        onTap: widget.onTap,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            height: widget.height,
            decoration: widget.decoration?.copyWith(
               boxShadow: [
                 if (_isHovering)
                   BoxShadow(
                     color: Colors.black.withOpacity(0.15), // Slightly bolder shadow on hover
                     blurRadius: 20,
                     offset: const Offset(0, 10),
                   )
                 else
                    BoxShadow(
                     color: Colors.black.withOpacity(0.05),
                     blurRadius: 10,
                     offset: const Offset(0, 5),
                   )
               ]
            ),
            child: widget.builder(context, _isHovering),
          ),
        ),
      ),
    );
  }
}
