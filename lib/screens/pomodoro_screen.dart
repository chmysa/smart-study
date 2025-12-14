import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PomodoroScreen extends StatefulWidget {
  const PomodoroScreen({super.key});

  @override
  State<PomodoroScreen> createState() => _PomodoroScreenState();
}

class _PomodoroScreenState extends State<PomodoroScreen> {
  static const int workDuration = 25 * 60; // 25 min
  static const int shortBreak = 5 * 60; // 5 min
  static const int longBreak = 15 * 60; // 15 min

  int remainingTime = workDuration;
  bool isRunning = false;
  Timer? timer;
  int sessionCount = 0;

  void startTimer() {
    if (isRunning) return;

    isRunning = true;
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (remainingTime > 0) {
          remainingTime--;
        } else {
          timer?.cancel();
          isRunning = false;
          sessionCount++;
          _startBreak();
        }
      });
    });
  }

  void pauseTimer() {
    timer?.cancel();
    setState(() => isRunning = false);
  }

  void resetTimer() {
    timer?.cancel();
    setState(() {
      remainingTime = workDuration;
      isRunning = false;
    });
  }

  void _startBreak() {
    setState(() {
      remainingTime = (sessionCount % 4 == 0) ? longBreak : shortBreak;
    });
  }

  String formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Pomodoro Timer"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
      body: Column(
        children: [

          SizedBox(
            height: 180,
            child: Lottie.asset(
              'assets/Musical.json',
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(height: 20),

          // Timer
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    formatTime(remainingTime),
                    style: const TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.lightBlue.shade300,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: startTimer,
                        child: const Text("Démarrer"),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.lightBlue.shade100,
                          foregroundColor: Colors.black87,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: pauseTimer,
                        child: const Text("Pause"),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade200,
                          foregroundColor: Colors.black87,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: resetTimer,
                        child: const Text("Réinitialiser"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Text(
                    "Sessions terminées : $sessionCount",
                    style: TextStyle(
                        fontSize: 16, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
