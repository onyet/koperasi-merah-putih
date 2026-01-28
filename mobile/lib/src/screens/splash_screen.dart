// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = '/';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _navigateTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 7))..repeat();

    // Start the navigation timer after first frame is painted so splash is visible
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateTimer = Timer(const Duration(seconds: 2), () {
        if (!mounted) return;
        Navigator.of(context).pushReplacementNamed('/login');
      });
    });
  }

  @override
  void dispose() {
    _navigateTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Widget _blob(Color color, double size, Alignment alignment, double phase) {
    // Animated circular blob that gently moves using sin/cos
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        final dx = math.sin((t + phase) * 2 * math.pi) * 30;
        final dy = math.cos((t + phase) * 2 * math.pi) * 20;
        return Transform.translate(
          offset: Offset(dx, dy),
          child: child,
        );
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: color.withAlpha(115), blurRadius: 60, spreadRadius: 6),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Blobs positioned around
                Positioned(top: 80, left: -40, child: _blob(const Color(0xFFDBEAFE).withAlpha(230), 200, Alignment.topLeft, 0.0)),

                Positioned(top: 120, right: -40, child: _blob(const Color(0xFFFDE68A).withAlpha(230), 180, Alignment.topRight, 0.33)),

                Positioned(bottom: 100, left: 40, child: _blob(const Color(0xFFD1FAE5).withAlpha(230), 220, Alignment.bottomLeft, 0.66)),


                // Main content (positioned slightly above center like design)
                Positioned.fill(
                  child: Align(
                    alignment: const Alignment(0, -0.08),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ScaleTransition(
                          scale: Tween<double>(begin: 0.96, end: 1.02).animate(
                            CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.18, curve: Curves.easeInOut)),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              // Logo container: tries to load `assets/logo.png`, falls back to Icon
                              Container(
                                width: 116,
                                height: 116,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(28),
                                  color: Colors.white,
                                  gradient: LinearGradient(colors: [Colors.white, Colors.grey.shade50]),
                                  boxShadow: [
                                    BoxShadow(color: Colors.black.withAlpha(15), blurRadius: 20, offset: const Offset(0, 10)),
                                  ],
                                  border: Border.all(color: Colors.grey.shade100),
                                ),
                                child: Center(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: SizedBox(
                                      width: 56,
                                      height: 56,
                                      child: Image.asset(
                                        'assets/logo.png',
                                        fit: BoxFit.contain,
                                        errorBuilder: (context, error, stack) => Icon(Icons.handshake_rounded, size: 52, color: primary),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // small pulse dot
                              Positioned(
                                top: -8,
                                right: -8,
                                child: SizedBox(
                                  width: 28,
                                  height: 28,
                                  child: Center(
                                    child: AnimatedBuilder(
                                      animation: _controller,
                                      builder: (context, child) {
                                        final t = (_controller.value * 2) % 1.0;
                                        final scale = 0.9 + (0.4 * (0.5 + 0.5 * math.sin(2 * math.pi * t)));
                                        final opacity = 0.6 + 0.4 * (0.5 + 0.5 * math.sin(2 * math.pi * t));
                                        return Transform.scale(
                                          scale: scale,
                                          child: Container(
                                            width: 12,
                                            height: 12,
                                            decoration: BoxDecoration(color: Colors.amber.withAlpha((opacity * 255).toInt()), shape: BoxShape.circle),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text('Koperasi Desa', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.black87)),
                        const SizedBox(height: 6),
                        Text('Merah Putih', style: TextStyle(fontSize: 32, color: primary, fontWeight: FontWeight.w900)),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('AMAN', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF9CA3AF), letterSpacing: 2.0)),
                            Container(width: 6, height: 6, margin: const EdgeInsets.symmetric(horizontal: 12), decoration: BoxDecoration(color: Colors.grey.shade300, shape: BoxShape.circle)),
                            const Text('TRANSPARAN', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF9CA3AF), letterSpacing: 2.0)),
                            Container(width: 6, height: 6, margin: const EdgeInsets.symmetric(horizontal: 12), decoration: BoxDecoration(color: Colors.grey.shade300, shape: BoxShape.circle)),
                            const Text('UNTUK ANGGOTA', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF9CA3AF), letterSpacing: 2.0)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom version text and small indicator strip
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 48, height: 6, decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(8))),
                      const SizedBox(height: 8),
                      Text('Secure Fintech v2.0.1', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[400], fontSize: 11)),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
