import 'package:flutter/material.dart';
import 'onboarding2.dart';
import 'login_screen.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171021),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.location_on_outlined, color: Color(0xFFC9A7F5), size: 26),
                  SizedBox(width: 4),
                  Text('Eventora', style: TextStyle(color: Color(0xFFC9A7F5), fontSize: 24, fontWeight: FontWeight.w500)),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                flex: 5,
                child: Center(
                  child: Image.asset('assets/images/onboarding2.png', fit: BoxFit.contain, width: double.infinity),
                ),
              ),
              const Text('Discover Amazing\nEvents', style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold, height: 1.1)),
              const SizedBox(height: 14),
              const Text('Explore concerts, festivals, workshops and more happening near you', style: TextStyle(color: Color(0xFFB9A8C9), fontSize: 16, height: 1.4)),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // SKIP - اب یہ Skip ہو جائے گا، Login پر جائے گا
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
                      decoration: BoxDecoration(color: const Color(0xFF8A7A9B).withOpacity(0.6), borderRadius: BorderRadius.circular(30)),
                      child: const Text('Skip', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                  Row(
                    children: [
                      Container(width: 12, height: 12, decoration: const BoxDecoration(color: Color(0xFFA86BFF), shape: BoxShape.circle)),
                      const SizedBox(width: 8),
                      Container(width: 12, height: 12, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle)),
                      const SizedBox(width: 8),
                      Container(width: 12, height: 12, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle)),
                    ],
                  ),
                  // NEXT - اب یہ Onboarding 2 کھولے گا
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Onboarding2()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                      decoration: BoxDecoration(color: const Color(0xFFA86BFF), borderRadius: BorderRadius.circular(30)),
                      child: Row(
                        children: const [
                          Text('Next', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600)),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}