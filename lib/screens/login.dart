import 'package:flutter/material.dart';
import 'dart:ui';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _hidePass = true;
  bool _isLoading = false;
  final _email = TextEditingController();
  final _pass = TextEditingController();
  String? _emailError;
  String? _passError;

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  void _onLogin() {
    FocusScope.of(context).unfocus();
    setState(() {
      _emailError = null;
      _passError = null;
      if (_email.text.trim().isEmpty) {
        _emailError = 'Please enter your email';
      } else if (!_isValidEmail(_email.text.trim())) {
        _emailError = 'Invalid email';
      }
      if (_pass.text.isEmpty) {
        _passError = 'Please enter your password';
      } else if (_pass.text.length < 6) {
        _passError = 'Password must be at least 6 characters';
      }
    });
    if (_emailError != null || _passError != null) return;
    setState(() => _isLoading = true);
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Successful!'), backgroundColor: Color(0xFFD9B45B)),
      );
    });
  }

  void _forgotPassword() {
    final forgotEmail = TextEditingController();
    final newPass = TextEditingController();
    final confirmPass = TextEditingController();
    String? forgotError;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF241A33),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              title: const Text('Forgot Password', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w600)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Enter your email and new password', style: TextStyle(color: Color(0xFFB9A8C9), fontSize: 13)),
                  const SizedBox(height: 16),
                  _dialogField(forgotEmail, 'Enter your email', false),
                  const SizedBox(height: 12),
                  _dialogField(newPass, 'New Password', true),
                  const SizedBox(height: 12),
                  _dialogField(confirmPass, 'Confirm New Password', true),
                  if (forgotError != null) ...[
                    const SizedBox(height: 10),
                    Text(forgotError!, style: const TextStyle(color: Colors.redAccent, fontSize: 13)),
                  ],
                ],
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel', style: TextStyle(color: Colors.white54))),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD9B45B)),
                  onPressed: () {
                    if (!_isValidEmail(forgotEmail.text.trim())) {
                      setDialogState(() => forgotError = 'Invalid email');
                      return;
                    }
                    if (newPass.text.length < 6) {
                      setDialogState(() => forgotError = 'Password must be at least 6 characters');
                      return;
                    }
                    if (newPass.text != confirmPass.text) {
                      setDialogState(() => forgotError = 'Passwords do not match');
                      return;
                    }
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Password reset successfully!'), backgroundColor: Color(0xFFD9B45B)),
                    );
                    _pass.text = newPass.text;
                  },
                  child: const Text('Reset Password', style: TextStyle(color: Colors.black)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _dialogField(TextEditingController c, String hint, bool isPass) {
    return TextField(
      controller: c,
      obscureText: isPass,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38, fontSize: 14),
        filled: true,
        fillColor: Colors.white.withOpacity(0.08),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171021),
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2A1A3D),
              Color(0xFF171021),
              Color(0xFF0F0A18),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -90, right: -60,
              child: Container(
                width: 300, height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [const Color(0xFFD9B45B).withOpacity(0.28), Colors.transparent]),
                ),
              ),
            ),
            Positioned(
              top: 220, left: -110,
              child: Container(
                width: 280, height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [const Color(0xFF9A7BFF).withOpacity(0.22), Colors.transparent]),
                ),
              ),
            ),
            Positioned(
              bottom: -80, right: -40,
              child: Container(
                width: 260, height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [const Color(0xFFE88BB1).withOpacity(0.14), Colors.transparent]),
                ),
              ),
            ),
            Positioned(
              top: 0, left: 0, right: 0,
              child: Container(height: 1, color: const Color(0xFFD9B45B).withOpacity(0.25)),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.only(
                      left: 24, right: 24, top: 16,
                      bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight - 40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          // ======== فکس کیا ہوا لوگو - اب آئیکن بڑا اور صاف نظر آئے گا ========
                          Center(
                            child: Container(
                              width: 84, height: 84,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFF5E6A8), Color(0xFFD9B45B)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(color: const Color(0xFFD9B45B).withOpacity(0.35), blurRadius: 24, spreadRadius: 2)
                                ],
                              ),
                              child: const Icon(
                                Icons.celebration,
                                color: Colors.black,
                                size: 48, // پہلے 36 تھا، اب 48 کر دیا تاکہ بڑا نظر آئے
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Center(child: Text('EventNest', style: TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 3, fontWeight: FontWeight.w500))),
                          const SizedBox(height: 6),
                          const Center(child: Text('Welcome Back', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w600))),
                          const SizedBox(height: 8),
                          const Center(child: Text('Login to plan your next event', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFFB9A8C9), fontSize: 15))),
                          const SizedBox(height: 32),

                          const Text('Email', style: TextStyle(color: Colors.white, fontSize: 14)),
                          const SizedBox(height: 8),
                          _textField(_email, 'Enter your email', Icons.email_outlined, false, TextInputType.emailAddress),
                          if (_emailError != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(_emailError!, style: const TextStyle(color: Colors.redAccent, fontSize: 13))),
                          const SizedBox(height: 18),

                          const Text('Password', style: TextStyle(color: Colors.white, fontSize: 14)),
                          const SizedBox(height: 8),
                          _textField(_pass, 'Enter your password', Icons.lock_outline, true, TextInputType.visiblePassword),
                          if (_passError != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(_passError!, style: const TextStyle(color: Colors.redAccent, fontSize: 13))),
                          const SizedBox(height: 10),

                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: _forgotPassword,
                              child: const Text('Forgot Password?', style: TextStyle(color: Color(0xFFD9B45B), fontSize: 13)),
                            ),
                          ),
                          const SizedBox(height: 28),

                          GestureDetector(
                            onTap: _isLoading ? null : _onLogin,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD9B45B),
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [BoxShadow(color: const Color(0xFFD9B45B).withOpacity(0.25), blurRadius: 16, offset: const Offset(0, 6))],
                              ),
                              child: _isLoading
                                  ? const Center(child: SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.black, strokeWidth: 2.5)))
                                  : const Text('Get Started', textAlign: TextAlign.center, style: TextStyle(color: Colors.black, fontSize: 19, fontWeight: FontWeight.w600)),
                            ),
                          ),
                          const SizedBox(height: 22),
                          Row(children: [Expanded(child: Container(height: 1, color: Colors.white12)), const Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text('OR', style: TextStyle(color: Colors.white54, fontSize: 12))), Expanded(child: Container(height: 1, color: Colors.white12))]),
                          const SizedBox(height: 18),
                          Row(children: [Expanded(child: _socialButton(Icons.g_mobiledata, 'Google')), const SizedBox(width: 12), Expanded(child: _socialButton(Icons.apple, 'Apple'))]),
                          const SizedBox(height: 28),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Don't have an account? ", style: TextStyle(color: Colors.white54, fontSize: 14)),
                              GestureDetector(onTap: () {}, child: const Text('Sign Up', style: TextStyle(color: Color(0xFFD9B45B), fontSize: 14, fontWeight: FontWeight.w600))),
                            ],
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textField(TextEditingController c, String hint, IconData icon, bool isPass, TextInputType type) {
    return Container(
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.09), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white12)),
      child: TextField(
        controller: c,
        keyboardType: type,
        textInputAction: isPass ? TextInputAction.done : TextInputAction.next,
        obscureText: isPass ? _hidePass : false,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white38),
          prefixIcon: Icon(icon, color: Colors.white54),
          suffixIcon: isPass ? IconButton(icon: Icon(_hidePass ? Icons.visibility_off : Icons.visibility, color: Colors.white54), onPressed: () => setState(() => _hidePass = !_hidePass)) : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _socialButton(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white12)),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: Colors.white, size: 24), const SizedBox(width: 8), Text(label, style: const TextStyle(color: Colors.white, fontSize: 15))]),
    );
  }
}