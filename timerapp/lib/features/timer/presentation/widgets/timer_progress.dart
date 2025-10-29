import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timerapp/features/timer/application/timer_bloc.dart';
import 'package:timerapp/features/timer/presentation/widgets/timer_text.dart';

/// Widget that displays a circular progress indicator around the timer text
class TimerProgress extends StatelessWidget {
  const TimerProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
      builder: (context, state) {
        // Calculate progress value (0.0 to 1.0)
        final progress = state.initialDuration > 0
            ? state.duration / state.initialDuration
            : 0.0;

        return SizedBox(
          width: 250,
          height: 250,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Circular progress indicator
              SizedBox(
                width: 250,
                height: 250,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 8,
                  backgroundColor: Colors.grey.withOpacity(0.3),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    _getProgressColor(progress),
                  ),
                ),
              ),
              // Timer text in the center
              const TimerText(),
            ],
          ),
        );
      },
    );
  }

  /// Get color based on progress (green -> yellow -> red)
  Color _getProgressColor(double progress) {
    if (progress > 0.5) {
      return Colors.green;
    } else if (progress > 0.25) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }
}
