import 'package:flutter/material.dart';
import 'login.dart';
import 'onboarding3.dart';
class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171021),
      body: SafeArea(
        // === بس یہ SingleChildScrollView لگایا ہے، تاکہ Overflow نہ آئے ===
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 70, height: 5, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10))),
                    const SizedBox(width: 8),
                    const Text('2 of 3', style: TextStyle(color: Colors.white54, fontSize: 14)),
                    const SizedBox(width: 8),
                    Container(width: 70, height: 5, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10))),
                  ],
                ),
                const SizedBox(height: 18),

                // کارڈ - اب تھوڑا اور چھوٹا کر دیا ہے 290 سے 250
                SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 18, right: 18, top: 28,
                        child: Container(
                          height: 185,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8A7A9B).withOpacity(0.45),
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 8, right: 8, top: 46,
                        child: Container(
                          height: 190,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A2138),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _guestRow('AJ', const Color(0xFFD9B45B), 'Alex Johnson', "RSVP'D"),
                              _guestRowPending(),
                              _guestRow('KL', const Color(0xFF8EA2FF), 'Confirmed', 'Confirmed'),
                            ],
                          ),
                        ),
                      ),
                      const Positioned(left: 18, top: 0, child: Icon(Icons.send, color: Color(0xFFD9B45B), size: 30)),
                      const Positioned(left: 105, top: -6, child: Icon(Icons.mail_outline, color: Color(0xFFD9B45B), size: 26)),
                      const Positioned(left: 150, top: 6, child: Icon(Icons.calendar_month_outlined, color: Color(0xFFD9B45B), size: 28)),
                      const Positioned(right: 35, top: 10, child: Icon(Icons.account_circle_outlined, color: Color(0xFFD9B45B), size: 30)),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                const Text(
                  'Manage Guests Easily',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 29, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Send invitations, track RSVPs, and manage your guest list effortlessly in one place.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFFB9A8C9), fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 18),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: 10, height: 10, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle, border: Border.all(color: Colors.white38))),
                    const SizedBox(width: 8),
                    Container(width: 12, height: 12, decoration: const BoxDecoration(color: Color(0xFFD9B45B), shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Container(width: 10, height: 10, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle, border: Border.all(color: Colors.white38))),
                  ],
                ),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(color: const Color(0xFF8A7A9B).withOpacity(0.7), borderRadius: BorderRadius.circular(8)),
                        child: const Text('Skip', style: TextStyle(color: Colors.white, fontSize: 15)),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
Navigator.push(context, MaterialPageRoute(builder: (context) => const Onboarding3()));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [Color(0xFFF5E6A8), Color(0xFFD9B45B)]),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: const [
                            Text('Next', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w600)),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward, color: Colors.black, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _guestRow(String initials, Color circleColor, String name, String badge) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(color: const Color(0xFF3A2E4D), borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: circleColor, width: 1.5)),
            child: Center(child: Text(initials, style: TextStyle(color: circleColor, fontSize: 13))),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.check_circle, color: Color(0xFFD9B45B), size: 17),
          const SizedBox(width: 5),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFD9B45B))),
            child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  Widget _guestRowPending() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(color: const Color(0xFF3A2E4D), borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFB9A8E8), width: 1.5)),
            child: const Center(child: Text('SM', style: TextStyle(color: Color(0xFFB9A8E8), fontSize: 13))),
          ),
          const SizedBox(width: 10),
          Container(width: 13, height: 13, decoration: const BoxDecoration(color: Color(0xFFD9B45B), shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white54)),
            child: const Text('Pending', style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}