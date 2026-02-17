import 'dart:async';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

enum MealPhase { eating, resting, finished }

class TimerProvider extends ChangeNotifier {
  Timer? _timer;
  final AudioPlayer _audioPlayer = AudioPlayer();

  MealPhase _phase = MealPhase.eating;

  bool _breakDone = false; // 🆕 break only once

  int _totalSeconds = 60; // eat = 1 min
  int _remainingSeconds = 60;

  bool _isRunning = false;
  bool _soundOn = true;

  // ---------------- GETTERS ----------------
  MealPhase get phase => _phase;
  int get remainingSeconds => _remainingSeconds;
  bool get isRunning => _isRunning;
  bool get soundOn => _soundOn;
  bool get breakDone => _breakDone;

  double get progress {
    if (_totalSeconds == 0) return 0;
    return 1 - (_remainingSeconds / _totalSeconds);
  }

  // ---------------- ACTIONS ----------------
  void start() {
    if (_isRunning) return;
    _isRunning = true;
    _startTimer();
  }

  void pause() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }

  void reset() {
    _timer?.cancel();
    _phase = MealPhase.eating;
    _breakDone = false;
    _totalSeconds = 60;
    _remainingSeconds = 60;
    _isRunning = false;
    notifyListeners();
  }

  void toggleSound(bool value) {
    _soundOn = value;
    notifyListeners();
  }

  /// 🆕 User finishes early (only works before break)
  void skipEatingAndStartRest() {
    if (_phase != MealPhase.eating || _breakDone) return;

    _timer?.cancel();
    _phase = MealPhase.resting;
    _totalSeconds = 15;
    _remainingSeconds = 15;
    _isRunning = true;

    notifyListeners();
    _startTimer();
  }

  // ---------------- INTERNAL ----------------
  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remainingSeconds > 0) {
        _remainingSeconds--;

        // 🔔 Play sound in last 5 seconds
        if (_soundOn && _remainingSeconds <= 5 && _remainingSeconds > 0) {
          _playBeep();
        }

        notifyListeners();
      } else {
        _handlePhaseCompletion();
      }
    });
  }

  void _handlePhaseCompletion() {
    _timer?.cancel();

    if (_phase == MealPhase.eating) {
      if (!_breakDone) {
        // ➜ FIRST EAT → REST
        _phase = MealPhase.resting;
        _totalSeconds = 15;
        _remainingSeconds = 15;

        notifyListeners();
        _startTimer();
      } else {
        // ➜ SECOND EAT → FINISH
        _phase = MealPhase.finished;
        _isRunning = false;
        notifyListeners();
      }
    } else if (_phase == MealPhase.resting) {
      // ➜ REST → SECOND EAT
      _breakDone = true;
      _phase = MealPhase.eating;
      _totalSeconds = 60;
      _remainingSeconds = 60;

      notifyListeners();
      _startTimer();
    }
  }

  void _playBeep() {
    try {
      _audioPlayer.play(AssetSource('sounds/bell.mp3'));
    } catch (e) {
      debugPrint('Sound error: $e');
    }
  }
}
