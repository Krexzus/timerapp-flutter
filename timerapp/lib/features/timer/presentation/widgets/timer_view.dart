import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timerapp/features/timer/application/timer_bloc.dart';
import 'package:timerapp/features/timer/data/services/audio_service.dart';
import 'package:timerapp/features/timer/presentation/widgets/actions_buttons.dart';
import 'package:timerapp/features/timer/presentation/widgets/background.dart';
import 'package:timerapp/features/timer/presentation/widgets/laps_list.dart';
import 'package:timerapp/features/timer/presentation/widgets/timer_progress.dart';

/// The TimerView class in Dart defines a widget for displaying a timer with associated actions in a
/// responsive layout.
class TimerView extends StatefulWidget {
  const TimerView({super.key});

  @override
  State<TimerView> createState() => _TimerViewState();
}

class _TimerViewState extends State<TimerView> {
  AudioService? _audioService;

  @override
  void initState() {
    super.initState();
    // Create a fresh audio service
    _audioService = AudioService();
  }

  @override
  void dispose() {
    _audioService?.dispose();
    _audioService = null;
    super.dispose();
  }

  Future<void> _playCompletionSound() async {
    // Create a fresh service for each playback to avoid state issues
    final audioService = AudioService();
    try {
      await audioService.playCompletionSound();
    } finally {
      // Don't dispose immediately, let the sound finish
      Future.delayed(const Duration(seconds: 3), () {
        audioService.dispose();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Timer')),
      resizeToAvoidBottomInset: false,
      body: BlocListener<TimerBloc, TimerState>(
        listener: (context, state) {
          // Play sound when timer finishes
          if (state is TimerFinished) {
            _playCompletionSound();
            // Show a snackbar notification
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white),
                    const SizedBox(width: 12),
                    const Text('¡Tiempo terminado!'),
                  ],
                ),
                duration: const Duration(seconds: 3),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isPortrait = constraints.maxHeight > constraints.maxWidth;
            final verticalPadding = isPortrait
                ? constraints.maxHeight * 0.1
                : constraints.maxHeight * 0.05;
            return Stack(
              children: [
                const Background(),
                _TimerViewContent(verticalPadding: verticalPadding),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The _TimerViewContent class is a StatelessWidget in Dart that displays a TimerProgress widget with specified
/// vertical padding, ActionButtons, and LapsList below it.
class _TimerViewContent extends StatelessWidget {
  const _TimerViewContent({required this.verticalPadding});

  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(vertical: verticalPadding),
            child: const Center(child: TimerProgress()),
          ),
          const ActionsButtons(),
          const SizedBox(height: 20),
          LapsList(),
        ],
      ),
    );
  }
}
