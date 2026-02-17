import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/timer_provider.dart';
import '../time_formatter.dart';
import '../widgets/circular_timer.dart';

class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => _onBackPressed(context),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text("Mindful Meal Timer"),
          backgroundColor: Colors.black,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => _onBackPressed(context),
          ),
        ),
        body: Consumer<TimerProvider>(
          builder: (context, timer, _) {
            if (timer.phase == MealPhase.finished) {
              return _FinishedView(timer: timer);
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  timer.phase == MealPhase.eating
                      ? "Time to eat mindfully"
                      : "Take a mindful break",
                  style: const TextStyle(fontSize: 24, color: Colors.white),
                ),

                const SizedBox(height: 50),

                CircularTimer(
                  progress: timer.progress,
                  timeText: formatTime(timer.remainingSeconds),
                ),

                const SizedBox(height: 40),

                SwitchListTile(
                  title: const Text(
                    "Sound On",
                    style: TextStyle(color: Colors.white),
                  ),
                  value: timer.soundOn,
                  onChanged: timer.toggleSound,
                ),

                const SizedBox(height: 30),

                // START / PAUSE
                SizedBox(
                  width: 250,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: timer.isRunning ? timer.pause : timer.start,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      foregroundColor: Colors.black,
                    ),
                    child: Text(
                      timer.isRunning ? "PAUSE" : "START",
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 🆕 "I AM FULL" OPTION (ONLY DURING EATING)
                if (timer.phase == MealPhase.eating)
                  TextButton(
                    onPressed: timer.skipEatingAndStartRest,
                    child: const Text(
                      "Let’s stop – I am full now",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ------------------------------
  // BACK PRESS HANDLER
  // ------------------------------
  Future<bool> _onBackPressed(BuildContext context) async {
    final timerProvider = Provider.of<TimerProvider>(context, listen: false);

    final shouldGoBack = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade900,
          title: const Text(
            "Leave Timer?",
            style: TextStyle(color: Colors.white),
          ),
          content: const Text(
            "If you go back, the timer will stop and reset.",
            style: TextStyle(color: Colors.grey),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("CONTINUE"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("GO BACK", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );

    if (shouldGoBack == true) {
      timerProvider.reset();
      Navigator.pop(context);
      return true;
    }
    return false;
  }
}

// ------------------------------
// FINISHED VIEW
// ------------------------------
class _FinishedView extends StatelessWidget {
  final TimerProvider timer;

  const _FinishedView({required this.timer});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 90),
          const SizedBox(height: 20),
          const Text(
            "Well done!\nListening to your body is a great step towards mindful eating.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: 220,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                timer.reset();
                Navigator.pop(context);
              },
              child: const Text(
                "BACK TO HUNGER",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
