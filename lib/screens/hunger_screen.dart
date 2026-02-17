// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import '../providers/hunger_provider.dart';
// import 'timer_screen.dart';

// class HungerScreen extends StatelessWidget {
//   const HungerScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         title: const Text("Hunger Level"),
//         backgroundColor: Colors.black,
//       ),
//       body: Consumer<HungerProvider>(
//         builder: (context, hungerProvider, _) {
//           return Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text(
//                 "Current Hunger Level?",
//                 style: TextStyle(fontSize: 26, color: Colors.white),
//               ),

//               const SizedBox(height: 40),

//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: List.generate(4, (index) {
//                   final level = index + 1;
//                   final isSelected = hungerProvider.level == level;

//                   return GestureDetector(
//                     onTap: () => hungerProvider.setLevel(level),
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 12),
//                       width: 70,
//                       height: 70,
//                       decoration: BoxDecoration(
//                         color: isSelected ? Colors.green : Colors.grey.shade800,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Center(
//                         child: Text(
//                           "$level",
//                           style: const TextStyle(
//                             fontSize: 22,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                   );
//                 }),
//               ),

//               const SizedBox(height: 80),

//               SizedBox(
//                 width: 250,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => const TimerScreen()),
//                     );
//                   },
//                   child: const Text("NEXT"),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/hunger_provider.dart';
import 'timer_screen.dart';

class HungerScreen extends StatelessWidget {
  const HungerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Hunger Level"),
        backgroundColor: Colors.black,
      ),
      body: Consumer<HungerProvider>(
        builder: (context, hungerProvider, _) {
          final level = hungerProvider.level;

          final config = _hungerConfig[level]!;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Top helper text
                const Text(
                  "First things first, select your",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 10),

                // Title
                const Text(
                  "Current Hunger Level?",
                  style: TextStyle(fontSize: 28, color: Colors.white),
                ),

                const SizedBox(height: 20),

                // Selected number
                Text(
                  "$level",
                  style: const TextStyle(
                    fontSize: 40,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 10),

                // Subtitle
                Text(
                  config.subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey, fontSize: 16),
                ),

                const SizedBox(height: 60),

                // Number selector
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (index) {
                    final itemLevel = index + 1;
                    final isSelected = itemLevel == level;

                    return GestureDetector(
                      onTap: () => hungerProvider.setLevel(itemLevel),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 14),
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? _hungerConfig[itemLevel]!.color
                              : Colors.black,
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: _hungerConfig[itemLevel]!.color
                                        .withOpacity(0.4),
                                    blurRadius: 20,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : [],
                          border: Border.all(
                            color: isSelected
                                ? Colors.transparent
                                : Colors.grey.shade700,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "$itemLevel",
                            style: TextStyle(
                              fontSize: 22,
                              color: isSelected ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 60),

                // Bottom message
                Text(
                  config.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey, fontSize: 16),
                ),

                const SizedBox(height: 50),

                // Next button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TimerScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text("NEXT", style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// ------------------------------
/// UI CONFIG FOR EACH LEVEL
/// ------------------------------
class _HungerUIConfig {
  final String subtitle;
  final String message;
  final Color color;

  const _HungerUIConfig({
    required this.subtitle,
    required this.message,
    required this.color,
  });
}

const Map<int, _HungerUIConfig> _hungerConfig = {
  1: _HungerUIConfig(
    subtitle: "Not Hungry at all",
    message:
        "You're not even close to hungry yet. Drink some water or orange juice.",
    color: Color(0xFFFF9B7A),
  ),
  2: _HungerUIConfig(
    subtitle: "Some food are tempting, but not truly hungry",
    message:
        "Close, but not quite! This is prime calorie-burning time, try to wait for level 3.",
    color: Color(0xFFF5F06E),
  ),
  3: _HungerUIConfig(
    subtitle: "Strong hunger signals, but not starving",
    message: "Now we're talking. Enjoy your mindful meal.",
    color: Color(0xFF7FB08A),
  ),
  4: _HungerUIConfig(
    subtitle: "Famished. Just about anything looks good.",
    message: "Be careful—make sure not to eat too fast or too much.",
    color: Color(0xFFEF5A3C),
  ),
};
