import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'login.dart';

class Onboarding3 extends StatelessWidget {
  const Onboarding3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171021),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    // === اوپر سے ONBOARDING 3 اور Skip دونوں ہٹا دیے ہیں ===
                    const SizedBox(height: 10),

                    // === بیچ والا بجٹ چارٹ - ویسا ہی ===
                    SizedBox(
                      height: 280,
                      width: double.infinity,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 230, height: 230,
                            child: CustomPaint(painter: _BudgetPainter()),
                          ),
                          Container(
                            width: 105, height: 105,
                            decoration: BoxDecoration(
                              color: const Color(0xFF171021),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white12),
                            ),
                            child: const Icon(Icons.account_balance_wallet_outlined, color: Color(0xFFD9B45B), size: 52),
                          ),
                          const Positioned(
                            top: 6, right: 18,
                            child: Column(
                              children: [
                                Text('\$2,450', style: TextStyle(color: Color(0xFFD9B45B), fontSize: 13, fontWeight: FontWeight.w600)),
                                SizedBox(height: 2),
                                Icon(Icons.pie_chart, color: Color(0xFFD9B45B), size: 42),
                              ],
                            ),
                          ),
                          Positioned(top: 24, left: 0, child: _budgetChip(Icons.notifications_none, 'Venue', '\$1,200')),
                          Positioned(bottom: 26, right: 0, child: _budgetChip(Icons.calendar_month_outlined, 'Catering', '\$850', isGreen: true)),
                          Positioned(bottom: 10, left: 6, child: _budgetChip(Icons.star_border, 'Decor', '\$400')),
                          Positioned(
                            bottom: 76, left: 10,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(width: 12, height: 22, color: const Color(0xFFD9B45B)),
                                const SizedBox(width: 3),
                                Container(width: 12, height: 34, color: const Color(0xFFE8D18A)),
                                const SizedBox(width: 3),
                                Container(width: 12, height: 44, color: const Color(0xFF6BB8B8)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),
                    const Text(
                      'Stay On Budget',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w500, fontFamily: 'serif'),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Monitor expenses in real time and keep your event costs under control.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFFB9A8C9), fontSize: 15, height: 1.4),
                    ),
                    const SizedBox(height: 28),

                    // === بس یہی ایک بٹن ہے نیچے - Get Started ===
                    // === اس پر کلک کرو گے تو اگلی سکرین (Login) پر چلے جاؤ گے ===
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD9B45B),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Text(
                          'Get Started',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(width: 11, height: 11, decoration: BoxDecoration(color: Colors.transparent, shape: BoxShape.circle, border: Border.all(color: Colors.white38))),
                        const SizedBox(width: 8),
                        Container(width: 11, height: 11, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle, border: Border.all(color: Colors.white38))),
                        const SizedBox(width: 8),
                        Container(width: 22, height: 11, decoration: BoxDecoration(color: const Color(0xFFD9B45B), borderRadius: BorderRadius.circular(10))),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _budgetChip(IconData icon, String title, String price, {bool isGreen = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF171021),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFD9B45B).withOpacity(0.7)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: isGreen ? const Color(0xFF8ED0C5) : Colors.white, fontSize: 13)),
              Text(price, style: TextStyle(color: isGreen ? const Color(0xFF8ED0C5) : const Color(0xFFD9B45B), fontSize: 14, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}

class _BudgetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paints = [
      Paint()..color = const Color(0xFFD9B45B)..style = PaintingStyle.stroke..strokeWidth = 34,
      Paint()..color = const Color(0xFFD9CFF5)..style = PaintingStyle.stroke..strokeWidth = 34,
      Paint()..color = const Color(0xFF6BB8B8)..style = PaintingStyle.stroke..strokeWidth = 34,
      Paint()..color = const Color(0xFFA88EEA)..style = PaintingStyle.stroke..strokeWidth = 34,
      Paint()..color = const Color(0xFFC9B8E8)..style = PaintingStyle.stroke..strokeWidth = 34,
      Paint()..color = const Color(0xFF8A7AB8)..style = PaintingStyle.stroke..strokeWidth = 34,
    ];
    double start = -math.pi / 2;
    final sweeps = [1.9, 1.1, 1.1, 0.9, 0.6, 0.6];
    for (int i = 0; i < sweeps.length; i++) {
      canvas.drawArc(rect, start, sweeps[i], false, paints[i]);
      start += sweeps[i] + 0.03;
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}