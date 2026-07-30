import 'package:flutter/material.dart';

class TypingIndicator extends StatefulWidget {
  const TypingIndicator({super.key});

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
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
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 18,
            child: Icon(
              Icons.smart_toy_rounded,
              size: 20,
            ),
          ),

          const SizedBox(width: 10),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context)
                  .colorScheme
                  .surfaceVariant,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(18),
              ),
            ),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (_, __) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _dot(0.0),
                    const SizedBox(width: 5),
                    _dot(0.2),
                    const SizedBox(width: 5),
                    _dot(0.4),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _dot(double delay) {
    double value = (_controller.value - delay);

    if (value < 0) {
      value += 1;
    }

    final scale = 0.6 + (0.4 * (1 - (value - 0.5).abs() * 2));

    return Transform.scale(
      scale: scale.clamp(0.6, 1.0),
      child: const CircleAvatar(
        radius: 4,
        backgroundColor: Colors.grey,
      ),
    );
  }
}