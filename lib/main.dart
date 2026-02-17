import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/hunger_provider.dart';
import 'providers/timer_provider.dart';
import 'screens/hunger_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HungerProvider()),
        ChangeNotifierProvider(create: (_) => TimerProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(),
        home: const HungerScreen(),
      ),
    );
  }
}
