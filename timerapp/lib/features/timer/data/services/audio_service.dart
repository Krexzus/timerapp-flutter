import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';

/// Service to handle audio playback for timer notifications
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  AudioPlayer? _audioPlayer;

  /// Get or create audio player
  AudioPlayer _getPlayer() {
    _audioPlayer?.dispose();
    _audioPlayer = AudioPlayer();
    return _audioPlayer!;
  }

  /// Initialize the audio player
  Future<void> initialize() async {
    // No need for persistent initialization
    // We'll create fresh players for each playback
  }

  /// Play completion sound using a platform-aware approach
  Future<void> playCompletionSound() async {
    try {
      if (kIsWeb) {
        // Use URL source for web
        await _playWebSound();
      } else {
        // Use multiple strategies for mobile devices
        await _playMobileSound();
      }
    } catch (e) {
      print('Error playing completion sound: $e');
      // Fallback to system sounds
      await _playSystemSound();
    }
  }

  /// Play sound for web platform using URL
  Future<void> _playWebSound() async {
    const soundUrl = 'https://actions.google.com/sounds/v1/alarms/beep_short.ogg';
    
    try {
      for (int i = 0; i < 3; i++) {
        final player = _getPlayer();
        await player.setVolume(1.0);
        await player.play(UrlSource(soundUrl));
        await Future.delayed(const Duration(milliseconds: 400));
        await player.stop();
      }
    } catch (e) {
      print('Error in web sound: $e');
      await _playSystemSound();
    }
  }

  /// Play sound for mobile platforms
  Future<void> _playMobileSound() async {
    try {
      const soundUrl = 'https://actions.google.com/sounds/v1/alarms/beep_short.ogg';
      
      // Play the sound 3 times
      for (int i = 0; i < 3; i++) {
        try {
          // Create a fresh player for each beep
          final player = _getPlayer();
          await player.setPlayerMode(PlayerMode.lowLatency);
          await player.setVolume(1.0);
          
          // Play and wait for completion
          await player.play(UrlSource(soundUrl));
          
          // Wait for the sound to play
          await Future.delayed(const Duration(milliseconds: 600));
          
          // Stop the player
          await player.stop();
          
          // Add haptic feedback
          await HapticFeedback.mediumImpact();
          
          // Small delay between beeps
          if (i < 2) {
            await Future.delayed(const Duration(milliseconds: 100));
          }
        } catch (e) {
          print('Error playing sound attempt ${i + 1}: $e');
          // If URL fails, use system sound for this attempt
          await SystemSound.play(SystemSoundType.alert);
          await HapticFeedback.heavyImpact();
          await Future.delayed(const Duration(milliseconds: 300));
        }
      }
    } catch (e) {
      print('Error in mobile sound: $e');
      await _playSystemSound();
    }
  }

  /// Play system sound as fallback
  Future<void> _playSystemSound() async {
    try {
      // Play system alert sound
      await SystemSound.play(SystemSoundType.alert);
      await Future.delayed(const Duration(milliseconds: 100));
      
      // Add strong haptic feedback
      try {
        await HapticFeedback.vibrate();
      } catch (e) {
        // Haptic might not be available
      }
      
      // Play additional clicks for emphasis
      for (int i = 0; i < 3; i++) {
        await Future.delayed(const Duration(milliseconds: 200));
        await SystemSound.play(SystemSoundType.click);
        try {
          await HapticFeedback.heavyImpact();
        } catch (e) {
          // Ignore haptic errors
        }
      }
    } catch (e) {
      print('Error in system sound: $e');
    }
  }

  /// Dispose the audio player
  void dispose() {
    _audioPlayer?.dispose();
    _audioPlayer = null;
  }
}
