import 'package:flutter/material.dart';
import 'package:gym_crm/core/theme/text/app_text_theme.dart';

class DayProgress extends StatefulWidget {
  const DayProgress({
    super.key,
    required this.dayInitial,
    required this.progress,
  });

  final String dayInitial;
  final double progress;

  @override
  State<DayProgress> createState() => _DayProgressState();
}

class _DayProgressState extends State<DayProgress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(
        seconds: widget.progress == 1.0 ? 1 : 2,
      ), // 1 second animation
    );

    _animation = Tween<double>(
      begin: 0,
      end: widget.progress, // progress value between 0 and 1
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward(); // starts animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return CircularProgressIndicator(
                value: _animation.value,
                strokeWidth: 4,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(switch (_animation
                    .value) {
                  0.0 => Colors.red, // No progress
                  < 0.5 => Colors.red,
                  > 0.5 && < 1 => Colors.blue,
                  1.0 => Colors.green, // Full progress
                  _ => Colors.orange, // Partial progress
                }),
              );
            },
          ),
          const SizedBox(height: 8),
          Text(
            widget.dayInitial,
            style: AppText.subhead(
              context,
              styleOverride: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
