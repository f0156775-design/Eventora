import 'package:flutter/material.dart';
import 'screens/onboarding1.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const EventoraApp());
}

class EventoraApp extends StatelessWidget {
  const EventoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Eventora',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF12101E),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Onboarding1()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF12101E),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Text(
                      'EVENTORA',
                      style: TextStyle(
                        fontSize: 52,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 5,
                        color: Color(0xFFD4AF37),
                      ),
                    ),
                    Positioned(
                      right: 32,
                      top: -22,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            color: Color(0xFFFFD700),
                            size: 26,
                          ),
                          Icon(
                            Icons.star,
                            color: Colors.white,
                            size: 9,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                const Text(
                  'Plan. Invite. Celebrate.',
                  style: TextStyle(
                    fontSize: 19,
                    letterSpacing: 3,
                    color: Color(0xFFD8D5E8),
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Column(
              children: [
                SizedBox(
                  width: 58,
                  height: 58,
                  child: CircularProgressIndicator(
                    color: const Color(0xFFD4AF37),
                    strokeWidth: 1.5,
                    backgroundColor: Colors.white.withOpacity(0.05),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Loading your events...',
                  style: TextStyle(
                    color: Color(0xFF8A87A3),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}